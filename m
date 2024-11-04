From: "pavankumar" <katakampavan.btech@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] harlequin-mysql: init at 0.3.0
Date: Mon, 04 Nov 2024 11:59:53 +0000
Message-ID: <353633.patch.94dee71a52d3@nixpkgs.nixlore.dev>
In-Reply-To: <353633@nixpkgs.nixlore.dev>
References: <353633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353633/commits/94dee71a52d3def9239f13ba794dbb6a15f0f2f4
X-GitHub-Login: knvpk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/harlequin/package.nix         |  4 +-
 .../harlequin-mysql/default.nix               | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 51 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/python-modules/harlequin-mysql/default.nix

diff --git a/pkgs/by-name/ha/harlequin/package.nix b/pkgs/by-name/ha/harlequin/package.nix
index ca41bb550b6d..521e00429864 100644
--- a/pkgs/by-name/ha/harlequin/package.nix
+++ b/pkgs/by-name/ha/harlequin/package.nix
@@ -8,6 +8,7 @@
   versionCheckHook,
   withPostgresAdapter ? true,
   withBigQueryAdapter ? true,
+  withMySQLAdapter ? true,
 }:
 python3Packages.buildPythonApplication rec {
   pname = "harlequin";
@@ -43,7 +44,8 @@ python3Packages.buildPythonApplication rec {
       packaging
     ]
     ++ lib.optionals withPostgresAdapter [ harlequin-postgres ]
-    ++ lib.optionals withBigQueryAdapter [ harlequin-bigquery ];
+    ++ lib.optionals withBigQueryAdapter [ harlequin-bigquery ]
+    ++ lib.optionals withMySQLAdapter [ harlequin-mysql ];
 
   pythonRelaxDeps = [
     "textual"
diff --git a/pkgs/development/python-modules/harlequin-mysql/default.nix b/pkgs/development/python-modules/harlequin-mysql/default.nix
new file mode 100644
index 000000000000..b08ca5a85eda
--- /dev/null
+++ b/pkgs/development/python-modules/harlequin-mysql/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  poetry-core,
+  python3Packages,
+}:
+
+buildPythonPackage rec {
+  pname = "harlequin-mysql";
+  version = "0.3.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "harlequin_mysql";
+    inherit version;
+    hash = "sha256-Ru9CxbZYVo9TQO5TwkHLEzPz4EkUgHwfg3Qeg1F4eLM=";
+  };
+
+  build-system = [
+    poetry-core
+  ];
+
+  dependencies = with python3Packages; [
+    mysql-connector
+  ];
+
+  pythonRelaxDeps = [
+    "mysql-connector-python"
+  ];
+
+
+  # To prevent circular dependency
+  # as harlequin-mysql requires harlequin which requires harlequin-mysql
+  doCheck = false;
+  pythonRemoveDeps = [
+    "harlequin"
+  ];
+
+  meta = {
+    description = "A Harlequin adapter for MySQL";
+    homepage = "https://pypi.org/project/harlequin-mysql/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ pcboy ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a9381870a0cd..9483e2cbcba0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5604,6 +5604,8 @@ self: super: with self; {
 
   harlequin-bigquery = callPackage ../development/python-modules/harlequin-bigquery { };
 
+  harlequin-mysql = callPackage ../development/python-modules/harlequin-mysql { };
+
   harlequin-postgres = callPackage ../development/python-modules/harlequin-postgres { };
 
   hass-client = callPackage ../development/python-modules/hass-client { };
