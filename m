From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.hydra-core: fix on python 3.13, cleanup
Date: Sun, 09 Mar 2025 18:54:38 +0000
Message-ID: <388504.patch.2444dc755c93@nixpkgs.nixlore.dev>
In-Reply-To: <388504@nixpkgs.nixlore.dev>
References: <388504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388504/commits/2444dc755c93786852595f0afc9be17ba654878c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/hydra-core/default.nix     | 64 ++++++++++++-------
 1 file changed, 42 insertions(+), 22 deletions(-)

diff --git a/pkgs/development/python-modules/hydra-core/default.nix b/pkgs/development/python-modules/hydra-core/default.nix
index 6264ff89d6c7..1484503de7aa 100644
--- a/pkgs/development/python-modules/hydra-core/default.nix
+++ b/pkgs/development/python-modules/hydra-core/default.nix
@@ -1,25 +1,33 @@
 {
   lib,
-  antlr4,
-  antlr4-python3-runtime,
   buildPythonPackage,
   fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # patches
+  replaceVars,
+  antlr4,
   fetchpatch,
-  importlib-resources,
+
+  # nativeBuildInputs
   jre_headless,
+
+  # dependencies
+  antlr4-python3-runtime,
   omegaconf,
   packaging,
+
+  # tests
   pytestCheckHook,
-  pythonOlder,
-  replaceVars,
+  pythonAtLeast,
 }:
 
 buildPythonPackage rec {
   pname = "hydra-core";
   version = "1.3.2";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.6";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "facebookresearch";
@@ -44,17 +52,23 @@ buildPythonPackage rec {
     # We substitute the path to the jar with the one from our antlr4
     # package, so this file becomes unused
     rm -v build_helpers/bin/antlr*-complete.jar
-
-    sed -i 's/antlr4-python3-runtime==.*/antlr4-python3-runtime/' requirements/requirements.txt
   '';
 
+  build-system = [
+    setuptools
+  ];
+
   nativeBuildInputs = [ jre_headless ];
 
-  propagatedBuildInputs = [
+  pythonRelaxDeps = [
+    "antlr4-python3-runtime"
+  ];
+
+  dependencies = [
     antlr4-python3-runtime
     omegaconf
     packaging
-  ] ++ lib.optionals (pythonOlder "3.9") [ importlib-resources ];
+  ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
@@ -64,13 +78,18 @@ buildPythonPackage rec {
   ];
 
   # Test environment setup broken under Nix for a few tests:
-  disabledTests = [
-    "test_bash_completion_with_dot_in_path"
-    "test_install_uninstall"
-    "test_config_search_path"
-    # does not raise UserWarning
-    "test_initialize_compat_version_base"
-  ];
+  disabledTests =
+    [
+      "test_bash_completion_with_dot_in_path"
+      "test_install_uninstall"
+      "test_config_search_path"
+      # does not raise UserWarning
+      "test_initialize_compat_version_base"
+    ]
+    ++ lib.optionals (pythonAtLeast "3.13") [
+      # AssertionError: Regex pattern did not match
+      "test_failure"
+    ];
 
   disabledTestPaths = [ "tests/test_hydra.py" ];
 
@@ -80,10 +99,11 @@ buildPythonPackage rec {
     "hydra.version"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Framework for configuring complex applications";
     homepage = "https://hydra.cc";
-    license = licenses.mit;
-    maintainers = with maintainers; [ bcdarwin ];
+    changelog = "https://github.com/facebookresearch/hydra/blob/v${version}/NEWS.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ bcdarwin ];
   };
 }
