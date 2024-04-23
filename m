From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/71] openmvs: CUDA fixups
Date: Tue, 23 Apr 2024 03:54:54 +0000
Message-ID: <306172.patch.e489a8f9ab04@nixpkgs.nixlore.dev>
In-Reply-To: <306172@nixpkgs.nixlore.dev>
References: <306172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306172/commits/e489a8f9ab046640d6c0dc4ab49c599cb0ecfd69
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/misc/openmvs/default.nix          | 34 ++++++++++++-------
 1 file changed, 22 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/science/misc/openmvs/default.nix b/pkgs/applications/science/misc/openmvs/default.nix
index acae3959c439..635ec952bd88 100644
--- a/pkgs/applications/science/misc/openmvs/default.nix
+++ b/pkgs/applications/science/misc/openmvs/default.nix
@@ -1,4 +1,5 @@
-{ lib
+{ config
+, lib
 , boost
 , breakpad
 , ceres-solver
@@ -17,8 +18,17 @@
 , pkg-config
 , stdenv
 , vcg
-}:
-stdenv.mkDerivation (finalAttrs: {
+}@inputs:
+
+let
+  inherit (opencv.cudaPackages)
+    backendStdenv
+    libcurand
+    ;
+  stdenv = builtins.throw "Don't use stdenv directly; use effectiveStdenv instead";
+  effectiveStdenv = if config.cudaSupport then backendStdenv else inputs.stdenv;
+in
+effectiveStdenv.mkDerivation (finalAttrs: {
   version = "2.2.0";
   pname = "openmvs";
 
@@ -30,8 +40,13 @@ stdenv.mkDerivation (finalAttrs: {
     fetchSubmodules = true;
   };
 
-  # SSE is enabled by default
-  cmakeFlags = [ (lib.cmakeBool "OpenMVS_USE_SSE" stdenv.isx86_64) ];
+  cmakeFlags = [
+    # SSE is enabled by default
+    (lib.cmakeBool "OpenMVS_USE_SSE" effectiveStdenv.isx86_64)
+    (lib.cmakeBool "OpenMVS_USE_CUDA" config.cudaSupport)
+  ] ++ lib.optionals config.cudaSupport [
+    (lib.cmakeFeature "CMAKE_CTEST_ARGUMENTS" "-E;PipelineTest")
+  ];
 
   buildInputs = [
     boost
@@ -45,10 +60,10 @@ stdenv.mkDerivation (finalAttrs: {
     libpng
     libtiff
     mpfr
-    opencv
+    (lib.getOutput "cxxdev" opencv)
     openmp
     vcg
-  ];
+  ] ++ lib.optionals config.cudaSupport [ libcurand ];
 
   nativeBuildInputs = [ cmake pkg-config ];
 
@@ -59,11 +74,6 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   doCheck = true;
-  checkPhase = ''
-    runHook preCheck
-    ctest
-    runHook postCheck
-  '';
 
   meta = {
     description = "Open Multi-View Stereo reconstruction library";
