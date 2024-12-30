From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] python313Packages.pyhidra: enable tests
Date: Mon, 30 Dec 2024 05:26:50 +0000
Message-ID: <369305.patch.cea70513ef0d@nixpkgs.nixlore.dev>
In-Reply-To: <369305@nixpkgs.nixlore.dev>
References: <369305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369305/commits/cea70513ef0d89784ba89cfa80aff66e179d4eef
X-GitHub-Login: spencerpogo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyhidra/default.nix        | 24 ++++++++++++++++++-
 1 file changed, 23 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyhidra/default.nix b/pkgs/development/python-modules/pyhidra/default.nix
index b469a4eea5e4..0afc76e3e63c 100644
--- a/pkgs/development/python-modules/pyhidra/default.nix
+++ b/pkgs/development/python-modules/pyhidra/default.nix
@@ -3,8 +3,9 @@
   buildPythonPackage,
   fetchFromGitHub,
   jpype1,
+  pytest-datadir,
+  pytestCheckHook,
   setuptools,
-  wheel,
 }:
 
 buildPythonPackage rec {
@@ -23,8 +24,29 @@ buildPythonPackage rec {
 
   dependencies = [ jpype1 ];
 
+  nativeCheckInputs = [
+    pytest-datadir
+    pytestCheckHook
+  ];
+
   pythonImportsCheck = [ "pyhidra" ];
 
+  disabledTests = [
+    # Tests require a running Ghidra instance
+    "test_invalid_jpype_keyword_arg"
+    "test_invalid_vm_arg_succeed"
+    "test_run_script"
+    "test_open_program"
+    "test_no_compiler"
+    "test_no_language_with_compiler"
+    "test_loader"
+    "test_invalid_loader_type"
+    "test_no_project"
+    "test_no_program"
+    "test_import_script"
+    "test_import_ghidra_base_java_packages"
+  ];
+
   meta = {
     description = "Provides direct access to the Ghidra API within a native CPython interpreter using jpype";
     homepage = "https://github.com/dod-cyber-crime-center/pyhidra";
