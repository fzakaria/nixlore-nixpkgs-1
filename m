From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ctranslate2: respect cudaSupport, cleanup
Date: Tue, 15 Apr 2025 11:37:26 +0000
Message-ID: <398840.patch.7183f3587813@nixpkgs.nixlore.dev>
In-Reply-To: <398840@nixpkgs.nixlore.dev>
References: <398840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398840/commits/7183f3587813e34fb8827e50316bee18a8df189c
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also fix typo in ctranslate2 __structuredAttrs.

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 pkgs/by-name/ct/ctranslate2/package.nix       |  5 ++--
 .../python-modules/ctranslate2/default.nix    | 29 ++++++++++++++-----
 2 files changed, 24 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ct/ctranslate2/package.nix b/pkgs/by-name/ct/ctranslate2/package.nix
index b74567470c41..2e2ff7126b81 100644
--- a/pkgs/by-name/ct/ctranslate2/package.nix
+++ b/pkgs/by-name/ct/ctranslate2/package.nix
@@ -7,7 +7,8 @@
   llvmPackages, # openmp
   withMkl ? false,
   mkl,
-  withCUDA ? config.cudaSupport,
+  cudaSupport ? config.cudaSupport,
+  withCUDA ? cudaSupport,
   withCuDNN ? withCUDA && (cudaPackages ? cudnn),
   cudaPackages,
   # Enabling both withOneDNN and withOpenblas is broken
@@ -30,7 +31,7 @@ stdenv'.mkDerivation (finalAttrs: {
   pname = "ctranslate2";
   version = "4.8.1";
 
-  __strutcturedAttrs = true;
+  __structuredAttrs = true;
   strictDeps = true;
 
   src = fetchFromGitHub {
diff --git a/pkgs/development/python-modules/ctranslate2/default.nix b/pkgs/development/python-modules/ctranslate2/default.nix
index 5c84d2b1ca1c..497272f3e9c0 100644
--- a/pkgs/development/python-modules/ctranslate2/default.nix
+++ b/pkgs/development/python-modules/ctranslate2/default.nix
@@ -18,14 +18,22 @@
   transformers,
   writableTmpDirAsHomeHook,
   wurlitzer,
+
+  config,
+  cudaSupport ? config.cudaSupport,
 }:
 
-buildPythonPackage rec {
-  inherit (ctranslate2-cpp) pname version src;
+let
+  ctranslate2-cpp' = ctranslate2-cpp.override { inherit cudaSupport; };
+in
+
+buildPythonPackage (finalAttrs: {
+  inherit (ctranslate2-cpp') pname version src;
   pyproject = true;
+  __structuredAttrs = true;
 
   # https://github.com/OpenNMT/CTranslate2/tree/master/python
-  sourceRoot = "${src.name}/python";
+  sourceRoot = "${finalAttrs.src.name}/python";
 
   postPatch = ''
     substituteInPlace pyproject.toml \
@@ -37,14 +45,18 @@ buildPythonPackage rec {
     setuptools
   ];
 
-  buildInputs = [ ctranslate2-cpp ];
+  buildInputs = [
+    ctranslate2-cpp'
+  ];
 
   dependencies = [
     numpy
     pyyaml
   ];
 
-  cmakeFlags = [ "-DCMAKE_POLICY_VERSION_MINIMUM=3.5" ];
+  cmakeFlags = [
+    # "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
+  ];
 
   pythonImportsCheck = [
     # https://opennmt.net/CTranslate2/python/overview.html
@@ -62,8 +74,8 @@ buildPythonPackage rec {
     wurlitzer
   ];
 
+  # run tests against build result, not sources
   preCheck = ''
-    # run tests against build result, not sources
     rm -rf ctranslate2
   '';
 
@@ -80,6 +92,7 @@ buildPythonPackage rec {
   disabledTestPaths = [
     # TODO: ModuleNotFoundError: No module named 'opennmt'
     "tests/test_opennmt_tf.py"
+
     # OSError: We couldn't connect to 'https://huggingface.co' to load this file
     "tests/test_transformers.py"
   ];
@@ -87,8 +100,8 @@ buildPythonPackage rec {
   meta = {
     description = "Fast inference engine for Transformer models";
     homepage = "https://github.com/OpenNMT/CTranslate2";
-    changelog = "https://github.com/OpenNMT/CTranslate2/blob/${src.rev}/CHANGELOG.md";
+    changelog = "https://github.com/OpenNMT/CTranslate2/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ hexa ];
   };
-}
+})
