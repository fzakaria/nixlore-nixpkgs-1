From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] python311Packages.vllm: reorder, filter, rename attrs as conventional
Date: Thu, 18 Jul 2024 20:14:38 +0000
Message-ID: <328258.patch.d40fd0fd8203@nixpkgs.nixlore.dev>
In-Reply-To: <328258@nixpkgs.nixlore.dev>
References: <328258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328258/commits/d40fd0fd8203bdd2142f953abfcf681e539787ff
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pep-517 attr names, no native torch, phase order

Co-authored-by: cfhammill <christopher.hammill@unityhealth.to>
---
 .../python-modules/vllm/default.nix           | 44 ++++++++++---------
 1 file changed, 23 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
index 80ad9a2ac5bd..0839f2ce3bbd 100644
--- a/pkgs/development/python-modules/vllm/default.nix
+++ b/pkgs/development/python-modules/vllm/default.nix
@@ -60,6 +60,8 @@ buildPythonPackage rec {
   version = "0.5.3.post1";
   pyproject = true;
 
+  stdenv = if cudaSupport then cudaPackages.backendStdenv else args.stdenv;
+
   src = fetchFromGitHub {
     owner = "vllm-project";
     repo = pname;
@@ -67,13 +69,6 @@ buildPythonPackage rec {
     hash = "sha256-++DK2Y2zz+1KrEcdQc5XFrSjc7fCwMD2DQ/RqY7PoFU=";
   };
 
-  stdenv = if cudaSupport then cudaPackages.backendStdenv else args.stdenv;
-
-  # Otherwise it tries to enumerate host supported ROCM gfx archs, and that is not possible due to sandboxing.
-  PYTORCH_ROCM_ARCH = lib.optionalString rocmSupport (
-    lib.strings.concatStringsSep ";" rocmPackages.clr.gpuTargets
-  );
-
   # hipcc --version works badly on NixOS due to unresolved paths.
   postPatch =
     ''
@@ -85,26 +80,19 @@ buildPythonPackage rec {
         --replace "'hipcc', '--version'" "'${writeShellScript "hipcc-version-stub" "echo HIP version: 0.0"}'"
     '';
 
-  preBuild =
-    lib.optionalString rocmSupport ''
-      export ROCM_HOME=${rocmPackages.clr}
-      export PATH=$PATH:${rocmPackages.hipcc}
-    ''
-    + lib.optionalString cudaSupport ''
-      export CUDA_HOME=${cudaPackages.cuda_nvcc}
-    '';
-
   nativeBuildInputs = [
     cmake
     ninja
-    packaging
     pythonRelaxDepsHook
-    setuptools
-    torch
-    wheel
     which
   ] ++ lib.optionals rocmSupport [ rocmPackages.hipcc ];
 
+  build-system = [
+    packaging
+    setuptools
+    wheel
+  ];
+
   buildInputs =
     (lib.optionals cudaSupport (
       with cudaPackages;
@@ -129,7 +117,7 @@ buildPythonPackage rec {
       ]
     ));
 
-  propagatedBuildInputs =
+  dependencies =
     [
       aioprometheus
       fastapi
@@ -162,6 +150,20 @@ buildPythonPackage rec {
 
   dontUseCmakeConfigure = true;
 
+  # Otherwise it tries to enumerate host supported ROCM gfx archs, and that is not possible due to sandboxing.
+  PYTORCH_ROCM_ARCH = lib.optionalString rocmSupport (
+    lib.strings.concatStringsSep ";" rocmPackages.clr.gpuTargets
+  );
+
+  preBuild =
+    lib.optionalString rocmSupport ''
+      export ROCM_HOME=${rocmPackages.clr}
+      export PATH=$PATH:${rocmPackages.hipcc}
+    ''
+    + lib.optionalString cudaSupport ''
+      export CUDA_HOME=${cudaPackages.cuda_nvcc}
+    '';
+
   pythonRelaxDeps = true;
 
   pythonImportsCheck = [ "vllm" ];
