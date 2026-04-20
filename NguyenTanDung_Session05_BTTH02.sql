USE homework_ss5;
SET SQL_SAFE_UPDATES = 0;

CREATE TABLE EMPLOYEES_2(
	EMPID			INT PRIMARY KEY,
    EMPNAME			VARCHAR(255) NOT NULL,
    SALARY			INT NOT NULL,
    DEPTID			INT NOT NULL UNIQUE,
    PHONE 			VARCHAR(11) NOT NULL UNIQUE
);

INSERT INTO EMPLOYEES_2 (EMPID, EMPNAME, SALARY, DEPTID, PHONE)
VALUES
	(101, 'Nguyễn Thị Mai', 800, 1, '0901112233'),
	(102, 'Trần Văn Hùng', 400, 2, '0912223344'),
	(103, 'Lê Hoàng Phúc', 1500, 1, '0923334455'),
	(104, 'Nguyễn Tuấn Anh', 2500, 3, '0934445566'),
	(105, 'Phạm Trà My', 600, 2, '0945556677');
    
-- Bước 1 - Lọc cơ bản: Viết câu lệnh SELECT * để lấy dữ liệu từ bảng Employees. Sử dụng mệnh đề để tìm tất cả nhân viên có mức lương (Salary) lớn hơn 800.
SELECT * FROM EMPLOYEES_2
WHERE SALARY > 800;

-- Bước 2 - Lọc theo khoảng (BETWEEN): Viết câu truy vấn tìm các nhân viên có mức lương nằm trong khoảng từ 500 đến 1500.
SELECT * FROM EMPLOYEES_2
WHERE SALARY BETWEEN 500 AND 1500;

-- Bước 3 - Lọc theo tập hợp (IN): Viết câu truy vấn sử dụng từ khóa IN để lấy ra những nhân viên thuộc phòng ban số 1 và số 3.
SELECT * FROM EMPLOYEES_2
WHERE DEPTID IN (1, 3);

-- Bước 4 - Lọc theo chuỗi (LIKE): Viết câu lệnh tìm tất cả nhân viên mang họ “Nguyễn”.
SELECT * FROM EMPLOYEES_2
WHERE EMPNAME LIKE 'Nguyễn%';

-- Bước 5 - Phân loại (CASE WHEN): Viết câu truy vấn lấy ra 3 cột: EmpId, EmpName, Salary. Sau đó, tạo thêm một cột phân loại mức lương sử dụng cấu trúc CASE WHEN theo quy tắc sau: 
-- Nếu Salary < 500 thì hiển thị "Thực tập".
-- Nếu Salary < 1000 thì hiển thị "Nhân viên".
-- Nếu Salary < 2000 thì hiển thị "Trưởng nhóm".
-- Trường hợp còn lại (ELSE) hiển thị "Quản lý".
-- Đặt định danh (Alias) cho cột phân loại này là SalaryLevel.
SELECT 
	EMPID AS 'MÃ NHÂN VIÊN',
    EMPNAME AS 'TÊN NHÂN VIÊN',
    SALARY AS 'LƯƠNG',
    
	CASE 
		WHEN SALARY < 500 	THEN 'THỰC TẬP'
        WHEN SALARY < 1000 	THEN 'NHÂN VIÊN'
        WHEN SALARY < 2000 	THEN 'TRƯỞNG NHÓM'
        ELSE 'QUẨN LÝ' 
        END AS 'SALARYLEVEL'
FROM EMPLOYEES_2;

