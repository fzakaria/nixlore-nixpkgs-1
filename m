From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snakemake: 8.23.0 -> 8.29.0
Date: Sat, 01 Mar 2025 02:29:31 +0000
Message-ID: <385979.patch.6c34422ac84f@nixpkgs.nixlore.dev>
In-Reply-To: <385979@nixpkgs.nixlore.dev>
References: <385979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385979/commits/6c34422ac84fd8717a3535ae4d1d2ce4d11a8184
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snakemake/package.nix | 54 +++++++++++++--------------
 1 file changed, 27 insertions(+), 27 deletions(-)

diff --git a/pkgs/by-name/sn/snakemake/package.nix b/pkgs/by-name/sn/snakemake/package.nix
index 4f530aeb30c2..8b46b27e5fcb 100644
--- a/pkgs/by-name/sn/snakemake/package.nix
+++ b/pkgs/by-name/sn/snakemake/package.nix
@@ -1,21 +1,23 @@
 {
   lib,
   stdenv,
-  fetchPypi,
+  fetchFromGitHub,
   python3Packages,
   stress,
   versionCheckHook,
+  writableTmpDirAsHomeHook,
 }:
 
 python3Packages.buildPythonApplication rec {
   pname = "snakemake";
-  version = "8.23.0";
-
+  version = "8.29.0";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-XENI9VJW62KyrxDGSwQiygggYZOu9yW2QSNyp4BO9Us=";
+  src = fetchFromGitHub {
+    owner = "snakemake";
+    repo = "snakemake";
+    tag = "v${version}";
+    hash = "sha256-vGa0N5jbm+b4FH1rkvZI5yI005K0D5AP29JGK2wscps=";
   };
 
   postPatch = ''
@@ -25,11 +27,11 @@ python3Packages.buildPythonApplication rec {
       --replace-fail 'del os.environ["PYTHONPATH"]' "pass"
     substituteInPlace snakemake/unit_tests/__init__.py \
       --replace-fail '"unit_tests/templates"' '"'"$PWD"'/snakemake/unit_tests/templates"'
+    substituteInPlace snakemake/assets/__init__.py \
+      --replace-fail "raise err" "return bytes('err','ascii')"
   '';
 
-  build-system = with python3Packages; [
-    setuptools
-  ];
+  build-system = with python3Packages; [ setuptools ];
 
   dependencies = with python3Packages; [
     appdirs
@@ -68,17 +70,21 @@ python3Packages.buildPythonApplication rec {
   # for the current basic test suite. Slurm, Tibanna and Tes require extra
   # setup.
 
-  nativeCheckInputs = with python3Packages; [
-    numpy
-    pandas
-    pytestCheckHook
-    pytest-mock
-    requests-mock
-    snakemake-executor-plugin-cluster-generic
-    snakemake-storage-plugin-fs
-    stress
-    versionCheckHook
-  ];
+  nativeCheckInputs =
+    (with python3Packages; [
+      numpy
+      pandas
+      pytestCheckHook
+      pytest-mock
+      requests-mock
+      snakemake-executor-plugin-cluster-generic
+      snakemake-storage-plugin-fs
+      stress
+      versionCheckHook
+      polars
+    ])
+    ++ [ writableTmpDirAsHomeHook ];
+
   versionCheckProgramArg = [ "--version" ];
 
   pytestFlagsArray = [
@@ -140,13 +146,7 @@ python3Packages.buildPythonApplication rec {
       "test_scopes_submitted_to_cluster"
     ];
 
-  pythonImportsCheck = [
-    "snakemake"
-  ];
-
-  preCheck = ''
-    export HOME="$(mktemp -d)"
-  '';
+  pythonImportsCheck = [ "snakemake" ];
 
   meta = {
     homepage = "https://snakemake.github.io";
