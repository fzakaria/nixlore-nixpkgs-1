From: "Abhishek Adhikari" <abhiayush23@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.pymssql: init at 2.3.0
Date: Tue, 13 Aug 2024 13:17:14 +0000
Message-ID: <334385.patch.22a4262a53cd@nixpkgs.nixlore.dev>
In-Reply-To: <334385@nixpkgs.nixlore.dev>
References: <334385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334385/commits/22a4262a53cd719e2415fa740980f22508d5053c
X-GitHub-Login: sith-lord-vader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pymssql/default.nix        | 55 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/development/python-modules/pymssql/default.nix

diff --git a/pkgs/development/python-modules/pymssql/default.nix b/pkgs/development/python-modules/pymssql/default.nix
new file mode 100644
index 000000000000..e234606d1c86
--- /dev/null
+++ b/pkgs/development/python-modules/pymssql/default.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  freetds,
+  krb5-c,
+  openssl,
+  cython,
+  gevent,
+  psutil,
+  pytestCheckHook,
+  setuptools-scm,
+  sqlalchemy,
+  tomli,
+}:
+
+buildPythonPackage rec {
+  pname = "pymssql";
+  version = "2.3.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-8DTka1aAYdFxSPHe3qZI+dX2tzQOjP/g7bqhcTy0q6s=";
+  };
+
+  build-system = [
+    cython
+    setuptools-scm
+    tomli
+  ];
+
+  buildInputs = [
+    freetds
+    krb5-c
+    openssl
+  ];
+
+  nativeCheckInputs = [
+    gevent
+    psutil
+    pytestCheckHook
+    sqlalchemy
+  ];
+
+  pythonImportsCheck = [ "pymssql" ];
+
+  meta = with lib; {
+    changelog = "https://github.com/pymssql/pymssql/blob/v${version}/ChangeLog.rst";
+    description = "Simple database interface for Python that builds on top of FreeTDS to provide a Python DB-API (PEP-249) interface to Microsoft SQL Server";
+    homepage = "https://github.com/pymssql/pymssql";
+    license = licenses.lgpl21Plus;
+    maintainers = [ maintainers.sith-lord-vader ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ac6b04ff3897..63de1e1a3583 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11809,6 +11809,10 @@ self: super: with self; {
 
   pymsgbox = callPackage ../development/python-modules/pymsgbox { };
 
+  pymssql = callPackage ../development/python-modules/pymssql {
+    krb5-c = pkgs.krb5;
+  };
+
   pymsteams = callPackage ../development/python-modules/pymsteams { };
 
   py-multiaddr = callPackage ../development/python-modules/py-multiaddr { };
