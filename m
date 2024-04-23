From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/71] onnxruntime: CUDA fixups
Date: Tue, 23 Apr 2024 03:54:34 +0000
Message-ID: <306172.patch.8e923103ec02@nixpkgs.nixlore.dev>
In-Reply-To: <306172@nixpkgs.nixlore.dev>
References: <306172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306172/commits/8e923103ec024e9c77d5ed9fff00eb398e81782c
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/onnxruntime/default.nix         | 23 +++++++++++--------
 1 file changed, 14 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix
index 47f86fee58a7..e2391cf08389 100644
--- a/pkgs/development/libraries/onnxruntime/default.nix
+++ b/pkgs/development/libraries/onnxruntime/default.nix
@@ -113,10 +113,6 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     # TODO: Check if it can be dropped after 1.19.0
     # https://github.com/microsoft/onnxruntime/commit/b522df0ae477e59f60acbe6c92c8a64eda96cace
     ./update-re2.patch
-  ] ++ lib.optionals cudaSupport [
-    # We apply the referenced 1064.patch ourselves to our nix dependency.
-    #  FIND_PACKAGE_ARGS for CUDA was added in https://github.com/microsoft/onnxruntime/commit/87744e5 so it might be possible to delete this patch after upgrading to 1.17.0
-    ./nvcc-gsl.patch
   ];
 
   nativeBuildInputs = [
@@ -156,7 +152,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     libcurand # curand.h
     libcusparse # cusparse.h
     libcufft # cufft.h
-    cudnn # cudnn.h
+    cudnn_8 # cudnn.h -lcudnn; NOTE: As of release 1.16.3, this package is incompatible with CUDNN 9.x
     cuda_cudart
     nccl
   ]);
@@ -193,7 +189,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     (cmakeOptionType "PATH" "FETCHCONTENT_SOURCE_DIR_MP11" mp11.outPath)
     (cmakeOptionType "PATH" "FETCHCONTENT_SOURCE_DIR_ONNX" onnx.outPath)
     (cmakeOptionType "PATH" "FETCHCONTENT_SOURCE_DIR_PYTORCH_CPUINFO" cpuinfo.outPath)
-    (cmakeOptionType "PATH" "FETCHCONTENT_SOURCE_DIR_RE2" re2.outPath)
+    (cmakeOptionType "PATH" "FETCHCONTENT_SOURCE_DIR_RE2" re2.src.outPath)
     (cmakeOptionType "PATH" "FETCHCONTENT_SOURCE_DIR_SAFEINT" safeint.outPath)
     (cmakeFeature "FETCHCONTENT_TRY_FIND_PACKAGE_MODE" "ALWAYS")
     (cmakeBool "onnxruntime_BUILD_SHARED_LIB" true)
@@ -205,7 +201,6 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     (cmakeBool "onnxruntime_ENABLE_PYTHON" pythonSupport)
   ] ++ lib.optionals cudaSupport [
     (cmakeOptionType "PATH" "FETCHCONTENT_SOURCE_DIR_CUTLASS" cutlass.outPath)
-    (cmakeOptionType "PATH" "onnxruntime_CUDNN_HOME" cudaPackages.cudnn.outPath)
     (cmakeFeature "CMAKE_CUDA_ARCHITECTURES" cmakeCudaArchitecturesString)
     (cmakeFeature "onnxruntime_NVCC_THREADS" "1")
   ];
@@ -226,8 +221,18 @@ effectiveStdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     substituteInPlace cmake/libonnxruntime.pc.cmake.in \
       --replace-fail '$'{prefix}/@CMAKE_INSTALL_ @CMAKE_INSTALL_
-  '' + lib.optionalString (effectiveStdenv.hostPlatform.system == "aarch64-linux") ''
-    # https://github.com/NixOS/nixpkgs/pull/226734#issuecomment-1663028691
+  ''
+  # We don't use or set a single onnxruntime_CUDA_HOME directory, so do not add it to the list of link directories.
+  # Without this removal, the generated cmake_install.cmake used during the install phase tries to run an RPATH_CHANGE
+  # command which fails because the directory does not exist in the RPATH.
+  + lib.optionalString cudaSupport ''
+    substituteInPlace cmake/external/onnxruntime_external_deps.cmake \
+      --replace-fail \
+        'list(APPEND onnxruntime_LINK_DIRS ''${onnxruntime_CUDA_HOME}/lib64)' \
+        ""
+  ''
+  # https://github.com/NixOS/nixpkgs/pull/226734#issuecomment-1663028691
+  + lib.optionalString (effectiveStdenv.hostPlatform.system == "aarch64-linux") ''
     rm -v onnxruntime/test/optimizer/nhwc_transformer_test.cc
   '';
 
