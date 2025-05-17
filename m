From: "Zexin Yuan" <git@yzx9.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] opensubdiv: fix static target path
Date: Sat, 17 May 2025 16:30:12 +0000
Message-ID: <408041.patch.22c320b5dc64@nixpkgs.nixlore.dev>
In-Reply-To: <408041@nixpkgs.nixlore.dev>
References: <408041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408041/commits/22c320b5dc6412674b0ced5098f88853410c38b9
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opensubdiv/cmake-config.patch | 13 +++++++++++++
 pkgs/by-name/op/opensubdiv/package.nix        | 19 ++++++++++++++++---
 2 files changed, 29 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/op/opensubdiv/cmake-config.patch

diff --git a/pkgs/by-name/op/opensubdiv/cmake-config.patch b/pkgs/by-name/op/opensubdiv/cmake-config.patch
new file mode 100644
index 000000000000..214482a0e4b7
--- /dev/null
+++ b/pkgs/by-name/op/opensubdiv/cmake-config.patch
@@ -0,0 +1,13 @@
+diff --git a/opensubdiv-config.cmake.in b/opensubdiv-config.cmake.in
+index 08a005aa..48fd2cdc 100644
+--- a/opensubdiv-config.cmake.in
++++ b/opensubdiv-config.cmake.in
+@@ -1,6 +1,6 @@
+ @PACKAGE_INIT@
+ 
+-set_and_check(OpenSubdiv_INCLUDE_DIR "${PACKAGE_PREFIX_DIR}/@CMAKE_INSTALL_INCLUDEDIR@")
+-set_and_check(OpenSubdiv_LIB_DIR "${PACKAGE_PREFIX_DIR}/@CMAKE_INSTALL_LIBDIR@")
++set(OpenSubdiv_INCLUDE_DIR "@CMAKE_INSTALL_FULL_INCLUDEDIR@")
++set(OpenSubdiv_LIB_DIR "@CMAKE_INSTALL_FULL_LIBDIR@")
+ 
+ include("${CMAKE_CURRENT_LIST_DIR}/OpenSubdivTargets.cmake")
diff --git a/pkgs/by-name/op/opensubdiv/package.nix b/pkgs/by-name/op/opensubdiv/package.nix
index 8d42b97d3640..8fd12d64ab90 100644
--- a/pkgs/by-name/op/opensubdiv/package.nix
+++ b/pkgs/by-name/op/opensubdiv/package.nix
@@ -42,6 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optionals cudaSupport [
       cudaPackages.cuda_nvcc
     ];
+
   buildInputs =
     lib.optionals stdenv.hostPlatform.isUnix [
       libGLU
@@ -55,12 +56,18 @@ stdenv.mkDerivation (finalAttrs: {
       xorg.libXinerama
       xorg.libXi
     ]
-    ++ lib.optionals (openclSupport && stdenv.hostPlatform.isLinux) [ ocl-icd ]
-
+    ++ lib.optionals (openclSupport && stdenv.hostPlatform.isLinux) [
+      ocl-icd
+    ]
     ++ lib.optionals cudaSupport [
       cudaPackages.cuda_cudart
     ];
 
+  patches = [
+    # Prevent CMake from generating a redundant nested path like /nix/store/.../nix/store/...
+    ./cmake-config.patch
+  ];
+
   # It's important to set OSD_CUDA_NVCC_FLAGS,
   # because otherwise OSD might piggyback unwanted architectures:
   # https://github.com/PixarAnimationStudios/OpenSubdiv/blob/7d0ab5530feef693ac0a920585b5c663b80773b3/CMakeLists.txt#L602
@@ -105,9 +112,15 @@ stdenv.mkDerivation (finalAttrs: {
       ''
     else
       ''
-        moveToOutput "lib/*.a" $static
+        moveToOutput "lib/libosd*.a" $static
       '';
 
+  postFixup = ''
+    # Adjust static library path to reflect relocation to $static
+    sed -i -E "s|\\\$\{_IMPORT_PREFIX\}/lib/(libosd.*\.a)|$static/lib/\1|" \
+      $dev/lib/cmake/OpenSubdiv/OpenSubdivTargets-release.cmake
+  '';
+
   meta = {
     description = "Open-Source subdivision surface library";
     homepage = "http://graphics.pixar.com/opensubdiv";
