From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.sqlalchemy: 2.0.37 -> 2.0.38
Date: Thu, 06 Feb 2025 21:02:32 +0000
Message-ID: <379908.patch.706eb97de9da@nixpkgs.nixlore.dev>
In-Reply-To: <379908@nixpkgs.nixlore.dev>
References: <379908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379908/commits/706eb97de9da1b73f68a9d47fb6469aa7db2dc99
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/sqlalchemy/sqlalchemy/releases/tag/rel_2_0_38
---
 .../python-modules/sqlalchemy/default.nix     | 33 +++++++++----------
 1 file changed, 16 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/sqlalchemy/default.nix b/pkgs/development/python-modules/sqlalchemy/default.nix
index 44a129176dfe..fff3fe067247 100644
--- a/pkgs/development/python-modules/sqlalchemy/default.nix
+++ b/pkgs/development/python-modules/sqlalchemy/default.nix
@@ -15,6 +15,7 @@
 
   # optionals
   aiomysql,
+  # TODO: aioodbc
   aiosqlite,
   asyncmy,
   asyncpg,
@@ -28,10 +29,11 @@
   psycopg,
   psycopg2,
   psycopg2cffi,
-  # TODO: pymssql
+  pymssql,
   pymysql,
   pyodbc,
-  # TODO: sqlcipher3
+  sqlcipher3,
+  types-greenlet,
 
   # tests
   mock,
@@ -41,7 +43,7 @@
 
 buildPythonPackage rec {
   pname = "sqlalchemy";
-  version = "2.0.37";
+  version = "2.0.38";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -50,27 +52,28 @@ buildPythonPackage rec {
     owner = "sqlalchemy";
     repo = "sqlalchemy";
     tag = "rel_${lib.replaceStrings [ "." ] [ "_" ] version}";
-    hash = "sha256-KyYENF0c+Ki3k0Ba8v0quY86Jqi6EN3d0onHmzFnSOw=";
+    hash = "sha256-If4PEBD67pm0fs1TZkJTKNuFPRfc6SxIEm94ymyDvow=";
   };
 
   postPatch = ''
     sed -i '/tag_build = dev/d' setup.cfg
   '';
 
-  nativeBuildInputs = [ setuptools ] ++ lib.optionals (!isPyPy) [ cython ];
+  build-system = [ setuptools ] ++ lib.optionals (!isPyPy) [ cython ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     greenlet
     typing-extensions
   ];
 
   optional-dependencies = lib.fix (self: {
     asyncio = [ greenlet ];
-    mypy = [ mypy ];
-    mssql = [ pyodbc ];
-    mssql_pymysql = [
-      # TODO: pymssql
+    mypy = [
+      mypy
+      types-greenlet
     ];
+    mssql = [ pyodbc ];
+    mssql_pymysql = [ pymssql ];
     mssql_pyodbc = [ pyodbc ];
     mysql = [ mysqlclient ];
     mysql_connector = [ mysql-connector ];
@@ -86,14 +89,10 @@ buildPythonPackage rec {
     postgresql_psycopgbinary = [ psycopg ];
     pymysql = [ pymysql ];
     aiomysql = [ aiomysql ] ++ self.asyncio;
+    # TODO: aioodbc
     asyncmy = [ asyncmy ] ++ self.asyncio;
-    aiosqlite = [
-      aiosqlite
-      typing-extensions
-    ] ++ self.asyncio;
-    sqlcipher = [
-      # TODO: sqlcipher3
-    ];
+    aiosqlite = [ aiosqlite ] ++ self.asyncio;
+    sqlcipher = [ sqlcipher3 ];
   });
 
   nativeCheckInputs = [
