From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.modbus-tk: init at 1.1.1
Date: Tue, 06 Aug 2024 12:28:59 +0000
Message-ID: <332714.patch.d18755ae1c94@nixpkgs.nixlore.dev>
In-Reply-To: <332714@nixpkgs.nixlore.dev>
References: <332714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332714/commits/d18755ae1c94e869553f145ae810f5157ea0fbcf
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Module for simple Modbus interactions

https://github.com/ljean/modbus-tk
---
 .../python-modules/modbus-tk/default.nix      | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/modbus-tk/default.nix

diff --git a/pkgs/development/python-modules/modbus-tk/default.nix b/pkgs/development/python-modules/modbus-tk/default.nix
new file mode 100644
index 000000000000..6f1b502c615b
--- /dev/null
+++ b/pkgs/development/python-modules/modbus-tk/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pythonOlder,
+  pyserial,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "modbus-tk";
+  version = "1.1.1";
+  pyproject = true;
+
+  disabled = pythonOlder "3.10";
+
+  src = fetchFromGitHub {
+    owner = "ljean";
+    repo = "modbus-tk";
+    rev = "refs/tags/${version}";
+    hash = "sha256-zikfVMFdlOJvuKVQGEsK03i58X6BGFsGWGrGOJZGC0g=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ pyserial ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "modbus_tk" ];
+
+  pytestFlagsArray = [ "tests/unittest_*.py" ];
+
+  meta = with lib; {
+    description = "Module for simple Modbus interactions";
+    homepage = "https://github.com/ljean/modbus-tk";
+    license = licenses.lgpl21Only;
+    maintainers = with maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f22815913e25..6bc00ddd0a6c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7875,6 +7875,8 @@ self: super: with self; {
 
   mockupdb = callPackage ../development/python-modules/mockupdb { };
 
+  modbus-tk = callPackage ../development/python-modules/modbus-tk { };
+
   moddb = callPackage ../development/python-modules/moddb { };
 
   model-bakery = callPackage ../development/python-modules/model-bakery { };
