
CREATE TABLE Patients (
    Patient_ID INT PRIMARY KEY,
    Full_Name VARCHAR(100),
    Age INT,
    Room_Number INT,
    HIV_Status VARCHAR(50),
    Mental_Health_History VARCHAR(255)
);


CREATE TABLE Departments (
    Dept_ID INT PRIMARY KEY,
    Dept_Name VARCHAR(100)
);


CREATE TABLE Invoices (
    Invoice_ID INT PRIMARY KEY,
    Patient_ID INT,
    Dept_ID INT,
    Amount DECIMAL(10, 2),
    FOREIGN KEY (Patient_ID) REFERENCES Patients(Patient_ID),
    FOREIGN KEY (Dept_ID) REFERENCES Departments(Dept_ID)
);


INSERT INTO Patients (Patient_ID, Full_Name, Age, Room_Number, HIV_Status, Mental_Health_History)
VALUES
    (1, 'Minh Thu', 30, 101, 'Negative', 'None'),
    (2, 'Hồng Vân', 40, 102, 'Positive', 'Anxiety'),
    (3, 'Cao Cường', 25, 103, 'Negative', 'None');


INSERT INTO Departments (Dept_ID, Dept_Name) 
VALUES 
    (1, 'Nội'), 
    (2, 'Ngoại');


INSERT INTO Invoices (Invoice_ID, Patient_ID, Dept_ID, Amount) 
VALUES 
    (101, 1, 1, 500.00), 
    (102, 2, 1, 300.00), 
    (103, 3, 2, 1000.00);
    




CREATE VIEW Department_Revenue_View 
AS SELECT 
	d.Dept_Name,
	COUNT(i.Patient_ID) AS num_of_patients,
	SUM(Amount) AS total_amount
FROM invoices i
INNER JOIN departments d
ON d.Dept_ID = i.Dept_ID
GROUP BY i.Dept_ID;

SELECT * FROM Department_Revenue_View;


UPDATE Department_Revenue_View
SET total_amount = 800
WHERE num_of_patients = 1

