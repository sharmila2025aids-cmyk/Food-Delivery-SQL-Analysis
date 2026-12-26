-- 1. Total Revenue from Delivered Orders
SELECT SUM(Amount) AS TotalRevenue
FROM Orders
WHERE Status = 'Delivered';

-- 2. City-wise Delivered Orders
SELECT C.City, COUNT(O.OrderID) AS TotalOrders
FROM Customers C
INNER JOIN Orders O ON C.CustomerID = O.CustomerID
WHERE O.Status = 'Delivered'
GROUP BY C.City
ORDER BY TotalOrders DESC;

-- 3. Top Revenue Generating Cuisine
SELECT R.Cuisine, SUM(O.Amount) AS TotalRevenue
FROM Restaurants R
INNER JOIN Orders O ON R.RestaurantID = O.RestaurantID
WHERE O.Status = 'Delivered'
GROUP BY R.Cuisine
ORDER BY TotalRevenue DESC
LIMIT 1;

-- 4. Top 3 VIP Customers
SELECT C.CustomerName, SUM(O.Amount) AS TotalAmount
FROM Customers C
INNER JOIN Orders O ON C.CustomerID = O.CustomerID
WHERE O.Status = 'Delivered'
GROUP BY C.CustomerName
ORDER BY TotalAmount DESC
LIMIT 3;

-- 5. Inactive Customers (Never Ordered)
SELECT C.CustomerName, C.City
FROM Customers C
LEFT JOIN Orders O ON C.CustomerID = O.CustomerID
WHERE O.OrderID IS NULL;

-- 6. Rank 1 Restaurant per City
WITH Rank1_Restaurant AS (
    SELECT R.RestaurantName, R.City, SUM(O.Amount) AS TotalRevenue,
           RANK() OVER (PARTITION BY R.City ORDER BY SUM(O.Amount) DESC) AS Rnk
    FROM Restaurants R
    INNER JOIN Orders O ON R.RestaurantID = O.RestaurantID
    WHERE O.Status = 'Delivered'
    GROUP BY R.RestaurantName, R.City
)
SELECT RestaurantName, City, TotalRevenue
FROM Rank1_Restaurant
WHERE Rnk = 1;
