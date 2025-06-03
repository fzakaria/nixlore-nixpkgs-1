From: =?utf-8?q?Th=C3=A9o_Bori?= <theo1.bori@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dataclass-csv: init at 1.4.0
Date: Tue, 03 Jun 2025 17:06:13 +0000
Message-ID: <413655.patch.87499d4fba47@nixpkgs.nixlore.dev>
In-Reply-To: <413655@nixpkgs.nixlore.dev>
References: <413655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413655/commits/87499d4fba47b8fd0a1cf7847735144ed60ead48
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dataclass-csv/default.nix  | 46 +++++++++++++++++++
 .../dataclass-csv/deprecated_dependency.patch | 15 ++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 63 insertions(+)
 create mode 100644 pkgs/development/python-modules/dataclass-csv/default.nix
 create mode 100644 pkgs/development/python-modules/dataclass-csv/deprecated_dependency.patch

diff --git a/pkgs/development/python-modules/dataclass-csv/default.nix b/pkgs/development/python-modules/dataclass-csv/default.nix
new file mode 100644
index 000000000000..d229b2d017d4
--- /dev/null
+++ b/pkgs/development/python-modules/dataclass-csv/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytestCheckHook,
+  distutils,
+  setuptools,
+}:
+buildPythonPackage rec {
+  pname = "dataclass-csv";
+  version = "1.4.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "dfurtado";
+    repo = "dataclass-csv";
+    tag = version;
+    hash = "sha256-XDvQrKUtg5ptkF36xGlykhc395pmjBP/19m0EPDyaOM=";
+  };
+
+  patches = [
+    ./deprecated_dependency.patch
+  ];
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    distutils
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "dataclass_csv" ];
+
+  meta = {
+    description = "Map CSV data into dataclasses";
+    homepage = "https://github.com/dfurtado/dataclass-csv";
+    changelog = "https://github.com/dfurtado/dataclass-csv/releases/tag/${version}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ theobori ];
+  };
+}
diff --git a/pkgs/development/python-modules/dataclass-csv/deprecated_dependency.patch b/pkgs/development/python-modules/dataclass-csv/deprecated_dependency.patch
new file mode 100644
index 000000000000..32e518788892
--- /dev/null
+++ b/pkgs/development/python-modules/dataclass-csv/deprecated_dependency.patch
@@ -0,0 +1,15 @@
+diff --git a/setup.py b/setup.py
+index b998ace..4fa4b90 100644
+--- a/setup.py
++++ b/setup.py
+@@ -13,9 +13,7 @@ with open("HISTORY.md") as history_file:
+ 
+ requirements = []
+ 
+-setup_requirements = [
+-    "pytest-runner",
+-]
++setup_requirements = []
+ 
+ test_requirements = [
+     "pytest",
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fd3bdbff8f8a..6f07217d973d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3323,6 +3323,8 @@ self: super: with self; {
 
   databricks-sql-connector = callPackage ../development/python-modules/databricks-sql-connector { };
 
+  dataclass-csv = callPackage ../development/python-modules/dataclass-csv { };
+
   dataclass-factory = callPackage ../development/python-modules/dataclass-factory { };
 
   dataclass-wizard = callPackage ../development/python-modules/dataclass-wizard { };
