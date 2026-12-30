CREATE ROLE BookRole;

GRANT SELECT ON vBookStatus TO BookRole;

-- SQL*Plus / SQL Developer asks for the password when this runs.
SET DEFINE ON
CREATE USER library_reader IDENTIFIED BY "&reader_password";
GRANT CREATE SESSION TO library_reader;
GRANT BookRole TO library_reader;