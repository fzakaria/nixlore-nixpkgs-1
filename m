From: "Gavin Zhao" <git@gzgz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/28] rocmPackages_6.clr: avoid confusion with hipClangPath
Date: Sat, 22 Feb 2025 05:55:53 +0000
Message-ID: <384159.patch.1d5153452401@nixpkgs.nixlore.dev>
In-Reply-To: <384159@nixpkgs.nixlore.dev>
References: <384159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384159/commits/1d51534524013bba81297c10463a541d794d37da
X-GitHub-Login: GZGavinZhao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Gavin Zhao <git@gzgz.dev>
---
 pkgs/development/rocm-modules/6/clr/default.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/rocm-modules/6/clr/default.nix b/pkgs/development/rocm-modules/6/clr/default.nix
index 42222fc186c2..3cbac1e695a6 100644
--- a/pkgs/development/rocm-modules/6/clr/default.nix
+++ b/pkgs/development/rocm-modules/6/clr/default.nix
@@ -33,13 +33,14 @@
 }:
 
 let
-  hipClangPath = rocm-merged-llvm;
+  hipClang = rocm-merged-llvm;
+  hipClangPath = "${hipClang}/bin";
   wrapperArgs = [
     "--prefix PATH : $out/bin"
     "--prefix LD_LIBRARY_PATH : ${rocm-runtime}"
     "--set HIP_PLATFORM amd"
     "--set HIP_PATH $out"
-    "--set HIP_CLANG_PATH ${hipClangPath}/bin"
+    "--set HIP_CLANG_PATH ${hipClangPath}"
     "--set DEVICE_LIB_PATH ${rocm-device-libs}/amdgcn/bitcode"
     "--set HSA_PATH ${rocm-runtime}"
     "--set ROCM_PATH $out"
@@ -84,7 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxml2
     libX11
     khronos-ocl-icd-loader
-    hipClangPath
+    hipClang
     libffi
     zstd
     zlib
@@ -163,7 +164,7 @@ stdenv.mkDerivation (finalAttrs: {
       --replace "install(PROGRAMS \''${HIPCC_BIN_DIR}/hipconfig.bat DESTINATION bin)" ""
 
     substituteInPlace hipamd/src/hip_embed_pch.sh \
-      --replace "\''$LLVM_DIR/bin/clang" "${hipClangPath}/bin/clang"
+      --replace "\''$LLVM_DIR/bin/clang" "${hipClangPath}/clang"
 
     substituteInPlace opencl/khronos/icd/loader/icd_platform.h \
       --replace-fail '#define ICD_VENDOR_PATH "/etc/OpenCL/vendors/";' \
@@ -205,7 +206,7 @@ stdenv.mkDerivation (finalAttrs: {
     export HIP_PLATFORM=amd
     export HIP_DEVICE_LIB_PATH="${rocm-device-libs}/amdgcn/bitcode"
     export NIX_CC_USE_RESPONSE_FILE=0
-    export HIP_CLANG_PATH="${hipClangPath}/bin"
+    export HIP_CLANG_PATH="${hipClangPath}"
     export ROCM_LIBPATCH_VERSION="${ROCM_LIBPATCH_VERSION}"
     export HSA_PATH="${rocm-runtime}"' > $out/nix-support/setup-hook
 
@@ -220,7 +221,7 @@ stdenv.mkDerivation (finalAttrs: {
     # add version info to output (downstream rocmPackages look for this)
     ln -s ${rocm-core}/.info/ $out/.info
 
-    ln -s ${hipClangPath} $out/llvm
+    ln -s ${hipClang} $out/llvm
   '';
 
   disallowedRequisites = [
@@ -258,6 +259,8 @@ stdenv.mkDerivation (finalAttrs: {
         "1102"
       ] (target: "gfx${target}");
 
+      hipClangPath = hipClangPath;
+
       updateScript = rocmUpdateScript {
         name = finalAttrs.pname;
         inherit (finalAttrs.src) owner;
