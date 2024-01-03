From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.cx-oracle: rename from cx_oracle
Date: Wed, 03 Jan 2024 20:35:54 +0000
Message-ID: <278560.patch.9f402912f38f@nixpkgs.nixlore.dev>
In-Reply-To: <278560@nixpkgs.nixlore.dev>
References: <278560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278560/commits/9f402912f38f6aa15c50a2f851bf7b6a7dbe3da6
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cx-oracle/default.nix      | 29 +++++++++++++++++++
 .../python-modules/cx_oracle/default.nix      | 28 ------------------
 .../python-modules/patator/default.nix        |  4 +--
 .../python-modules/sqlalchemy/default.nix     |  4 +--
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 6 files changed, 35 insertions(+), 33 deletions(-)
 create mode 100644 pkgs/development/python-modules/cx-oracle/default.nix
 delete mode 100644 pkgs/development/python-modules/cx_oracle/default.nix

diff --git a/pkgs/development/python-modules/cx-oracle/default.nix b/pkgs/development/python-modules/cx-oracle/default.nix
new file mode 100644
index 000000000000..040f762c9f21
--- /dev/null
+++ b/pkgs/development/python-modules/cx-oracle/default.nix
@@ -0,0 +1,29 @@
+{ lib, buildPythonPackage, fetchPypi, odpic }:
+
+buildPythonPackage rec {
+  pname = "cx-oracle";
+  version = "8.3.0";
+
+  buildInputs = [ odpic ];
+
+  src = fetchPypi {
+    pname = "cx_Oracle";
+    inherit version;
+    sha256 = "3b2d215af4441463c97ea469b9cc307460739f89fdfa8ea222ea3518f1a424d9";
+  };
+
+  preConfigure = ''
+    export ODPIC_INC_DIR="${odpic}/include"
+    export ODPIC_LIB_DIR="${odpic}/lib"
+  '';
+
+  # Check need an Oracle database to run
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Python interface to Oracle";
+    homepage = "https://oracle.github.io/python-cx_Oracle";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ y0no ];
+  };
+}
diff --git a/pkgs/development/python-modules/cx_oracle/default.nix b/pkgs/development/python-modules/cx_oracle/default.nix
deleted file mode 100644
index 3b7d701f1114..000000000000
--- a/pkgs/development/python-modules/cx_oracle/default.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{ lib, buildPythonPackage, fetchPypi, odpic }:
-
-buildPythonPackage rec {
-  pname = "cx_Oracle";
-  version = "8.3.0";
-
-  buildInputs = [ odpic ];
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "3b2d215af4441463c97ea469b9cc307460739f89fdfa8ea222ea3518f1a424d9";
-  };
-
-  preConfigure = ''
-    export ODPIC_INC_DIR="${odpic}/include"
-    export ODPIC_LIB_DIR="${odpic}/lib"
-  '';
-
-  # Check need an Oracle database to run
-  doCheck = false;
-
-  meta = with lib; {
-    description = "Python interface to Oracle";
-    homepage = "https://oracle.github.io/python-cx_Oracle";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ y0no ];
-  };
-}
diff --git a/pkgs/development/python-modules/patator/default.nix b/pkgs/development/python-modules/patator/default.nix
index 62f75cf37cab..016f93b41975 100644
--- a/pkgs/development/python-modules/patator/default.nix
+++ b/pkgs/development/python-modules/patator/default.nix
@@ -1,7 +1,7 @@
 { lib
 , ajpy
 , buildPythonPackage
-, cx_oracle
+, cx-oracle
 , dnspython
 , fetchPypi
 , impacket
@@ -37,7 +37,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     ajpy
-    cx_oracle
+    cx-oracle
     dnspython
     impacket
     ipy
diff --git a/pkgs/development/python-modules/sqlalchemy/default.nix b/pkgs/development/python-modules/sqlalchemy/default.nix
index 95e357cabda9..ffa9c12755b0 100644
--- a/pkgs/development/python-modules/sqlalchemy/default.nix
+++ b/pkgs/development/python-modules/sqlalchemy/default.nix
@@ -17,7 +17,7 @@
 , aiosqlite
 , asyncmy
 , asyncpg
-, cx_oracle
+, cx-oracle
 , mariadb
 , mypy
 , mysql-connector
@@ -89,7 +89,7 @@ buildPythonPackage rec {
       mariadb
     ];
     oracle = [
-      cx_oracle
+      cx-oracle
     ];
     oracle_oracledb = [
       oracledb
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index e816cfe2a9a7..e4221e60c7a6 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -89,6 +89,7 @@ mapAliases ({
   cozy = throw "cozy was removed because it was not actually https://pypi.org/project/Cozy/."; # added 2022-01-14
   cryptography_vectors = "cryptography_vectors is no longer exposed in python*Packages because it is used for testing cryptography only."; # Added 2022-03-23
   cx_Freeze = cx-freeze; # added 2023-08-02
+  cx_oracle = cx-oracle; # added 2024-01-03
   d2to1 = throw "d2to1 is archived and no longer works with setuptools v68"; # added 2023-07-30
   dask-xgboost = throw "dask-xgboost was removed because its features are available in xgboost"; # added 2022-05-24
   dateutil = python-dateutil; # added 2021-07-03
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 27cf855a52d5..af33cb13ae1e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2522,7 +2522,7 @@ self: super: with self; {
 
   cx-freeze = callPackage ../development/python-modules/cx-freeze { };
 
-  cx_oracle = callPackage ../development/python-modules/cx_oracle { };
+  cx-oracle = callPackage ../development/python-modules/cx-oracle { };
 
   cxxfilt = callPackage ../development/python-modules/cxxfilt { };
 
