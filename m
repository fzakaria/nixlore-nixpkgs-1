From: "Abhishek Adhikari" <abhiayush23@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pymssql: init at 2.3.0
Date: Tue, 13 Aug 2024 09:50:49 +0000
Message-ID: <334343.patch.01a8f3dca48b@nixpkgs.nixlore.dev>
In-Reply-To: <334343@nixpkgs.nixlore.dev>
References: <334343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334343/commits/01a8f3dca48b9024cc0ac4c6f0c088485e0ce569
X-GitHub-Login: sith-lord-vader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 +++
 .../python-modules/pymssql/default.nix        | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/pymssql/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 289dc3e6f775..0d562792ceb2 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -19017,6 +19017,12 @@
     githubId = 74413170;
     name = "Johannes Klein";
   };
+  sith-lord-vader = {
+    email = "abhiayush23@gmail.com";
+    github = "sith-lord-vader";
+    githubId = 24388085;
+    name = "Abhishek Adhikari";
+  };
   sivteck = {
     email = "sivaram1992@gmail.com";
     github = "sivteck";
diff --git a/pkgs/development/python-modules/pymssql/default.nix b/pkgs/development/python-modules/pymssql/default.nix
new file mode 100644
index 000000000000..5fdc8c841a69
--- /dev/null
+++ b/pkgs/development/python-modules/pymssql/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  freetds,
+  krb5,
+  openssl,
+  cython,
+  setuptools-scm,
+  sqlparse,
+  tomli,
+}:
+
+buildPythonPackage rec {
+  pname = "pymssql";
+  version = "2.3.0";
+  format = "pyproject";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-8DTka1aAYdFxSPHe3qZI+dX2tzQOjP/g7bqhcTy0q6s=";
+  };
+
+  build-system = [
+    setuptools-scm
+    tomli
+    cython
+  ];
+
+  buildInputs = [
+    krb5
+    openssl
+    freetds
+  ];
+
+  propagatedBuildInputs = [ sqlparse ];
+
+  pythonImportsCheck = [ "pymssql" ];
+
+  meta = with lib; {
+    description = "A simple database interface for Python that builds on top of FreeTDS to provide a Python DB-API (PEP-249) interface to Microsoft SQL Server.";
+    homepage = "https://github.com/pymssql/pymssql";
+    license = licenses.lgpl21;
+    maintainers = [ maintainers.sith-lord-vader ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ac6b04ff3897..1e6b18e4d754 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11829,6 +11829,8 @@ self: super: with self; {
 
   pymvglive = callPackage ../development/python-modules/pymvglive { };
 
+  pymssql = callPackage ../development/python-modules/pymssql { };
+
   pymysensors = callPackage ../development/python-modules/pymysensors { };
 
   pymysql = callPackage ../development/python-modules/pymysql { };
