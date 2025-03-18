From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.pytest-notebook: modernize
Date: Tue, 18 Mar 2025 16:19:00 +0000
Message-ID: <391008.patch.c5c9572f0d52@nixpkgs.nixlore.dev>
In-Reply-To: <391008@nixpkgs.nixlore.dev>
References: <391008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391008/commits/c5c9572f0d527656de8828d1e7cfd148552a415e
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pytest-notebook/default.nix               | 28 +++++++++++--------
 1 file changed, 17 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-notebook/default.nix b/pkgs/development/python-modules/pytest-notebook/default.nix
index 69529207feac..73ed812f4c31 100644
--- a/pkgs/development/python-modules/pytest-notebook/default.nix
+++ b/pkgs/development/python-modules/pytest-notebook/default.nix
@@ -2,19 +2,28 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+
+  # build-system
   flit-core,
+
+  # dependencies
   attrs,
   jsonschema,
   nbclient,
   nbdime,
   nbformat,
+
+  # buildInputs
   pytest,
+
+  # tests
   black,
   coverage,
   ipykernel,
   pytest-cov-stub,
   pytest-regressions,
   pytestCheckHook,
+  writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -29,7 +38,7 @@ buildPythonPackage rec {
     hash = "sha256-LoK0wb7rAbVbgyURCbSfckWvJDef3tPY+7V4YU1IBRU=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     flit-core
   ];
 
@@ -38,7 +47,7 @@ buildPythonPackage rec {
     "nbclient"
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     attrs
     jsonschema
     nbclient
@@ -57,26 +66,23 @@ buildPythonPackage rec {
     pytest-cov-stub
     pytest-regressions
     pytestCheckHook
+    writableTmpDirAsHomeHook
   ];
 
-  preCheck = ''
-    export HOME="$TEMP"
-  '';
-
   disabledTests = [
+    # AssertionError: FILES DIFFER:
     "test_diff_to_string"
+
+    # pytest_notebook.execution.CoverageError: An error occurred while executing coverage start-up
+    # TypeError: expected str, bytes or os.PathLike object, not NoneType
     "test_execute_notebook_with_coverage"
     "test_regression_coverage"
-    "test_collection"
-    "test_setup_with_skip_meta"
-    "test_run_fail"
-    "test_run_pass_with_meta"
   ];
 
   __darwinAllowLocalNetworking = true;
 
   meta = {
-    changelog = "https://github.com/chrisjsewell/pytest-notebook/blob/${src.rev}/docs/source/changelog.md";
+    changelog = "https://github.com/chrisjsewell/pytest-notebook/blob/${src.tag}/docs/source/changelog.md";
     description = "Pytest plugin for regression testing and regenerating Jupyter Notebooks";
     homepage = "https://github.com/chrisjsewell/pytest-notebook";
     license = lib.licenses.bsd3;
