From: "Abhishek Adhikari" <abhishek.ad@media.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pymssql: init at 2.3.0
Date: Tue, 13 Aug 2024 07:31:59 +0000
Message-ID: <334325.patch.c0fd875000df@nixpkgs.nixlore.dev>
In-Reply-To: <334325@nixpkgs.nixlore.dev>
References: <334325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334325/commits/c0fd875000dfa0be78f390e9d3d0774441594aa0
X-GitHub-Login: sith-lord-vader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 +++
 .../python-modules/pymssql/default.nix        | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 58 insertions(+)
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
index 000000000000..e0c93c40a744
--- /dev/null
+++ b/pkgs/development/python-modules/pymssql/default.nix
@@ -0,0 +1,50 @@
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
+  tomli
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
+  propagatedBuildInputs = [
+    sqlparse
+  ];
+
+  pythonImportsCheck = [
+    "pymssql"
+  ];
+
+  meta = with lib; {
+    description = "A simple database interface for Python that builds on top of FreeTDS to provide a Python DB-API (PEP-249) interface to Microsoft SQL Server.";
+    homepage = "https://github.com/pymssql/pymssql";
+    license = licenses.lgpl21;
+    maintainers = [ maintainers.sith-lord-vader ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4b610e7c7013..9ba4342cb8db 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11829,6 +11829,8 @@ self: super: with self; {
 
   pymvglive = callPackage ../development/python-modules/pymvglive { };
 
+  pymssql = callPackage ../development/python-modules/pymssql { };
+
   pymysensors = callPackage ../development/python-modules/pymysensors { };
 
   pymysql = callPackage ../development/python-modules/pymysql { };
