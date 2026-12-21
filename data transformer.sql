-- ==========================================
-- PROJECT: DATA TRANSFORMER
-- DATABASE: MYSQL
-- ==========================================

CREATE DATABASE data_transformer;
USE data_transformer;

-- ==========================================
-- 1. CREATE CUSTOMERS TABLE
-- ==========================================

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    RegistrationDate DATE
);

-- ==========================================
-- 2. CREATE ORDERS TABLE
-- ==========================================

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    TotalAmount DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- ==========================================
-- 3. CREATE EMPLOYEES TABLE
-- ==========================================

CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Department VARCHAR(50),
    HireDate DATE,
    Salary DECIMAL(10,2)
);

-- ==========================================
-- INSERT SAMPLE CUSTOMERS
-- ==========================================

INSERT INTO Customers VALUES
(1, 'John', 'Doe', ' john.doe@email.com ', '2026-01-10'),
(2, 'Jane', 'Smith', 'jane.smith@email.com', '2026-02-15'),
(3, 'Alice', 'Brown', 'alice.brown@email.com', '2026-03-05'),
(4, 'Robert', 'Patel', 'robert.patel@email.com', '2026-04-20'),
(5, 'Emily', 'Shah', 'emily.shah@email.com', '2026-05-12'),
(6, 'David', 'Mehta', 'david.mehta@email.com', '2026-06-01');

-- ==========================================
-- INSERT SAMPLE ORDERS
-- ==========================================

INSERT INTO Orders VALUES
(101, 1, '2026-11-25', 150.50),
(102, 2, '2026-11-28', 1200.00),
(103, 1, '2026-12-02', 650.75),
(104, 3, '2026-12-05', 320.00),
(105, 4, '2026-12-10', 850.00),
(106, 2, '2026-12-14', 2100.00),
(107, 5, '2026-12-17', 480.00);

-- ==========================================
-- INSERT SAMPLE EMPLOYEES
-- ==========================================

INSERT INTO Employees VALUES
(1, 'Mark', 'Johnson', 'Sales', '2022-05-10', 45000),
(2, 'Susan', 'Lee', 'HR', '2021-08-15', 52000),
(3, 'Peter', 'Wilson', 'IT', '2020-02-20', 78000),
(4, 'Neha', 'Patel', 'Sales', '2023-01-12', 61000),
(5, 'Amit', 'Shah', 'IT', '2019-11-01', 92000),
(6, 'Riya', 'Mehta', 'Marketing', '2024-03-18', 38000);

-- ==========================================
-- QUERY 1: INNER JOIN
-- ==========================================

SELECT o.OrderID, c.FirstName, c.LastName,
       o.OrderDate, o.TotalAmount
FROM Orders o
INNER JOIN Customers c
ON o.CustomerID = c.CustomerID;

-- ==========================================
-- QUERY 2: LEFT JOIN
-- ==========================================

SELECT c.CustomerID, c.FirstName, c.LastName,
       o.OrderID, o.TotalAmount
FROM Customers c
LEFT JOIN Orders o
ON c.CustomerID = o.CustomerID;

-- ==========================================
-- QUERY 3: RIGHT JOIN
-- ==========================================

SELECT o.OrderID, o.TotalAmount,
       c.FirstName, c.LastName
FROM Customers c
RIGHT JOIN Orders o
ON c.CustomerID = o.CustomerID;

-- ==========================================
-- QUERY 4: FULL OUTER JOIN
-- MySQL uses UNION for this operation
-- ==========================================

SELECT c.CustomerID, c.FirstName,
       o.OrderID, o.TotalAmount
FROM Customers c
LEFT JOIN Orders o
ON c.CustomerID = o.CustomerID

UNION

SELECT c.CustomerID, c.FirstName,
       o.OrderID, o.TotalAmount
FROM Customers c
RIGHT JOIN Orders o
ON c.CustomerID = o.CustomerID;

-- ==========================================
-- QUERY 5: CUSTOMERS WITH ORDERS ABOVE AVERAGE
-- ==========================================

SELECT DISTINCT c.CustomerID, c.FirstName, c.LastName
FROM Customers c
JOIN Orders o
ON c.CustomerID = o.CustomerID
WHERE o.TotalAmount >
(SELECT AVG(TotalAmount) FROM Orders);

-- ==========================================
-- QUERY 6: EMPLOYEES ABOVE AVERAGE SALARY
-- ==========================================

SELECT *
FROM Employees
WHERE Salary >
(SELECT AVG(Salary) FROM Employees);

-- ==========================================
-- QUERY 7: EXTRACT YEAR AND MONTH
-- ==========================================

SELECT OrderID, OrderDate,
       YEAR(OrderDate) AS OrderYear,
       MONTH(OrderDate) AS OrderMonth
FROM Orders;

-- ==========================================
-- QUERY 8: DIFFERENCE BETWEEN DATES
-- ==========================================

SELECT OrderID, OrderDate,
       DATEDIFF(CURDATE(), OrderDate) AS DaysDifference
FROM Orders;

-- ==========================================
-- QUERY 9: FORMAT ORDER DATE
-- ==========================================

SELECT OrderID,
       DATE_FORMAT(OrderDate, '%d-%b-%Y') AS FormattedDate
FROM Orders;

-- ==========================================
-- QUERY 10: CONCATENATE FULL NAME
-- ==========================================

SELECT CustomerID,
       CONCAT(FirstName, ' ', LastName) AS FullName
FROM Customers;

-- ==========================================
-- QUERY 11: REPLACE JOHN WITH JONATHAN
-- ==========================================

SELECT CustomerID,
       REPLACE(FirstName, 'John', 'Jonathan') AS NewName
FROM Customers;

-- ==========================================
-- QUERY 12: UPPERCASE AND LOWERCASE
-- ==========================================

SELECT CustomerID,
       UPPER(FirstName) AS UpperName,
       LOWER(LastName) AS LowerName
FROM Customers;

-- ==========================================
-- QUERY 13: REMOVE EXTRA SPACES
-- ==========================================

SELECT CustomerID,
       TRIM(Email) AS CleanEmail
FROM Customers;

-- ==========================================
-- QUERY 14: RUNNING TOTAL
-- ==========================================

SELECT OrderID, OrderDate, TotalAmount,
       SUM(TotalAmount) OVER (
           ORDER BY OrderDate, OrderID
       ) AS RunningTotal
FROM Orders;

-- ==========================================
-- QUERY 15: RANK ORDERS
-- ==========================================

SELECT OrderID, TotalAmount,
       RANK() OVER (
           ORDER BY TotalAmount DESC
       ) AS OrderRank
FROM Orders;

-- ==========================================
-- QUERY 16: DISCOUNT USING CASE
-- ==========================================

SELECT OrderID, TotalAmount,
       CASE
           WHEN TotalAmount > 1000 THEN '10% Discount'
           WHEN TotalAmount > 500 THEN '5% Discount'
           ELSE 'No Discount'
       END AS Discount
FROM Orders;

-- ==========================================
-- QUERY 17: EMPLOYEE SALARY CATEGORY
-- ==========================================

SELECT EmployeeID, FirstName, LastName, Salary,
       CASE
           WHEN Salary >= 70000 THEN 'High'
           WHEN Salary >= 50000 THEN 'Medium'
           ELSE 'Low'
       END AS SalaryCategory
FROM Employees;

-- ==========================================
-- END OF PROJECT
-- ==========================================