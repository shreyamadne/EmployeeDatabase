CREATE DATABASE corporate_hr_system;

USE corporate_hr_system;

CREATE TABLE Employee (
    EmployeeID INT PRIMARY KEY,
    Name VARCHAR(50),
    Department VARCHAR(50)
);

CREATE TABLE Salary (
    EmployeeID INT,
    Salary DECIMAL(10,2),
    FinancialYear INT
);

CREATE TABLE Performance (
    EmployeeID INT,
    Rating VARCHAR(20),
    Tags VARCHAR(50)
);

INSERT INTO Employee VALUES
(101, 'Aarav', 'IT'),
(102, 'Diya', 'HR'),
(103, 'Vivaan', 'Finance'),
(104, 'Ananya', 'Marketing'),
(105, 'Aditya', 'Sales'),
(106, 'Ishita', 'IT'),
(107, 'Krishna', 'Operations'),
(108, 'Meera', 'Finance'),
(109, 'Arjun', 'HR'),
(110, 'Riya', 'Sales');

INSERT INTO Salary VALUES
(101, 950000, 2025),
(102, 700000, 2025),
(103, 1200000, 2025),
(104, 850000, 2025),
(105, 650000, 2025),
(106, 1000000, 2025),
(107, 800000, 2025),
(108, 1150000, 2025),
(109, 750000, 2025),
(110, 900000, 2025);

INSERT INTO Performance VALUES
(101, 'Excellent', 'Leadership'),
(102, 'Good', 'Teamwork'),
(103, 'Excellent', 'Innovation'),
(104, 'Average', 'Creativity'),
(105, 'Good', 'Sales Growth'),
(106, 'Excellent', 'Problem Solving'),
(107, 'Good', 'Operations'),
(108, 'Excellent', 'Financial Analysis'),
(109, 'Average', 'Communication'),
(110, 'Good', 'Customer Relations');

SELECT
    E.EmployeeID,
    E.Name,
    E.Department,
    S.Salary,
    S.FinancialYear,
    P.Rating,
    P.Tags
FROM Employee E
INNER JOIN Salary S
ON E.EmployeeID = S.EmployeeID
INNER JOIN Performance P
ON E.EmployeeID = P.EmployeeID;

SELECT
    E.EmployeeID,
    E.Name,
    E.Department,
    S.Salary
FROM Employee E
INNER JOIN Salary S
ON E.EmployeeID = S.EmployeeID
ORDER BY S.Salary DESC
LIMIT 5;

SELECT
    E.EmployeeID,
    E.Name,
    E.Department,
    S.Salary,
    P.Rating,
    P.Tags
FROM Employee E
INNER JOIN Salary S
ON E.EmployeeID = S.EmployeeID
INNER JOIN Performance P
ON E.EmployeeID = P.EmployeeID
WHERE P.Rating IN ('Good', 'Excellent')
ORDER BY S.Salary DESC
LIMIT 5;