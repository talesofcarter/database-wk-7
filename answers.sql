-- 1. Achieving 1NF (First Normal Form)
SELECT
    orderID,
    CustomerName,
    LTRIM (value) AS Product
FROM
    ProductDdetail CROSS APPLY STRING_SPLIT (Products, ',');

-- 2. Achieving 2NF (Second Normal Form)
-- step 1: Create a new table for orders
CREATE TABLE
    Orders AS
SELECT DISTINCT
    OrderID,
    CustomerName
FROM
    OrderDetails;

-- step 2: Create a new table for OrderDetails
SELECT
    OrderID,
    Product,
    Quantity
FROM
    OrderDetails;