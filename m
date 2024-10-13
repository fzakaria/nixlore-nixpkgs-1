From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] hdf4: format with nixfmt
Date: Sun, 13 Oct 2024 19:16:55 +0000
Message-ID: <348334.patch.521b04f3c86a@nixpkgs.nixlore.dev>
In-Reply-To: <348334@nixpkgs.nixlore.dev>
References: <348334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348334/commits/521b04f3c86a64d7d18c9226d0c17b06edf5abc0
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/hdf4/default.nix | 143 ++++++++++++++++++-------------
 1 file changed, 82 insertions(+), 61 deletions(-)

diff --git a/pkgs/tools/misc/hdf4/default.nix b/pkgs/tools/misc/hdf4/default.nix
index 6553c1c70d65..d0a37f4b7766 100644
--- a/pkgs/tools/misc/hdf4/default.nix
+++ b/pkgs/tools/misc/hdf4/default.nix
@@ -1,24 +1,27 @@
-{ lib
-, stdenv
-, fetchpatch
-, fetchurl
-, fixDarwinDylibNames
-, cmake
-, libjpeg
-, uselibtirpc ? stdenv.hostPlatform.isLinux
-, libtirpc
-, zlib
-, szipSupport ? false
-, szip
-, javaSupport ? false
-, jdk
-, fortranSupport ? false
-, gfortran
-, netcdfSupport ? false
+{
+  lib,
+  stdenv,
+  fetchpatch,
+  fetchurl,
+  fixDarwinDylibNames,
+  cmake,
+  libjpeg,
+  uselibtirpc ? stdenv.hostPlatform.isLinux,
+  libtirpc,
+  zlib,
+  szipSupport ? false,
+  szip,
+  javaSupport ? false,
+  jdk,
+  fortranSupport ? false,
+  gfortran,
+  netcdfSupport ? false,
 }:
+
 stdenv.mkDerivation rec {
   pname = "hdf";
   version = "4.2.15";
+
   src = fetchurl {
     url = "https://support.hdfgroup.org/ftp/HDF/releases/HDF${version}/src/hdf-${version}.tar.bz2";
     sha256 = "04nbgfxyj5jg4d6sr28162cxbfwqgv0sa7vz1ayzvm8wbbpkbq5x";
@@ -49,51 +52,63 @@ stdenv.mkDerivation rec {
     ./darwin-aarch64.patch
   ];
 
-  nativeBuildInputs = [
-    cmake
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    fixDarwinDylibNames
-  ] ++ lib.optional fortranSupport gfortran;
+  nativeBuildInputs =
+    [
+      cmake
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      fixDarwinDylibNames
+    ]
+    ++ lib.optional fortranSupport gfortran;
 
-  buildInputs = [
-    libjpeg
-    zlib
-  ]
-  ++ lib.optional javaSupport jdk
-  ++ lib.optional szipSupport szip
-  ++ lib.optional uselibtirpc libtirpc;
+  buildInputs =
+    [
+      libjpeg
+      zlib
+    ]
+    ++ lib.optional javaSupport jdk
+    ++ lib.optional szipSupport szip
+    ++ lib.optional uselibtirpc libtirpc;
 
-  preConfigure = lib.optionalString uselibtirpc ''
-    # Make tirpc discovery work with CMAKE_PREFIX_PATH
-    substituteInPlace config/cmake/FindXDR.cmake \
-      --replace 'find_path(XDR_INCLUDE_DIR NAMES rpc/types.h PATHS "/usr/include" "/usr/include/tirpc")' \
-                'find_path(XDR_INCLUDE_DIR NAMES rpc/types.h PATH_SUFFIXES include/tirpc)'
-  '' + lib.optionalString szipSupport ''
-    export SZIP_INSTALL=${szip}
-  '';
+  preConfigure =
+    lib.optionalString uselibtirpc ''
+      # Make tirpc discovery work with CMAKE_PREFIX_PATH
+      substituteInPlace config/cmake/FindXDR.cmake \
+        --replace 'find_path(XDR_INCLUDE_DIR NAMES rpc/types.h PATHS "/usr/include" "/usr/include/tirpc")' \
+                  'find_path(XDR_INCLUDE_DIR NAMES rpc/types.h PATH_SUFFIXES include/tirpc)'
+    ''
+    + lib.optionalString szipSupport ''
+      export SZIP_INSTALL=${szip}
+    '';
 
-  cmakeFlags = [
-    "-DBUILD_SHARED_LIBS=ON"
-    "-DHDF4_BUILD_TOOLS=ON"
-    "-DHDF4_BUILD_UTILS=ON"
-    "-DHDF4_BUILD_WITH_INSTALL_NAME=OFF"
-    "-DHDF4_ENABLE_JPEG_LIB_SUPPORT=ON"
-    "-DHDF4_ENABLE_NETCDF=${if netcdfSupport then "ON" else "OFF"}"
-    "-DHDF4_ENABLE_Z_LIB_SUPPORT=ON"
-    "-DJPEG_DIR=${libjpeg}"
-  ] ++ lib.optionals javaSupport [
-    "-DHDF4_BUILD_JAVA=ON"
-    "-DJAVA_HOME=${jdk}"
-  ] ++ lib.optionals szipSupport [
-    "-DHDF4_ENABLE_SZIP_ENCODING=ON"
-    "-DHDF4_ENABLE_SZIP_SUPPORT=ON"
-  ] ++ (if fortranSupport
-  then [
-    "-DHDF4_BUILD_FORTRAN=ON"
-    "-DCMAKE_Fortran_FLAGS=-fallow-argument-mismatch"
-  ]
-  else [ "-DHDF4_BUILD_FORTRAN=OFF" ]
-  );
+  cmakeFlags =
+    [
+      "-DBUILD_SHARED_LIBS=ON"
+      "-DHDF4_BUILD_TOOLS=ON"
+      "-DHDF4_BUILD_UTILS=ON"
+      "-DHDF4_BUILD_WITH_INSTALL_NAME=OFF"
+      "-DHDF4_ENABLE_JPEG_LIB_SUPPORT=ON"
+      "-DHDF4_ENABLE_NETCDF=${if netcdfSupport then "ON" else "OFF"}"
+      "-DHDF4_ENABLE_Z_LIB_SUPPORT=ON"
+      "-DJPEG_DIR=${libjpeg}"
+    ]
+    ++ lib.optionals javaSupport [
+      "-DHDF4_BUILD_JAVA=ON"
+      "-DJAVA_HOME=${jdk}"
+    ]
+    ++ lib.optionals szipSupport [
+      "-DHDF4_ENABLE_SZIP_ENCODING=ON"
+      "-DHDF4_ENABLE_SZIP_SUPPORT=ON"
+    ]
+    ++ (
+      if fortranSupport then
+        [
+          "-DHDF4_BUILD_FORTRAN=ON"
+          "-DCMAKE_Fortran_FLAGS=-fallow-argument-mismatch"
+        ]
+      else
+        [ "-DHDF4_BUILD_FORTRAN=OFF" ]
+    );
 
   env = lib.optionalAttrs stdenv.cc.isClang {
     NIX_CFLAGS_COMPILE = toString [
@@ -113,7 +128,9 @@ stdenv.mkDerivation rec {
 
   checkPhase =
     let
-      excludedTestsRegex = lib.optionalString (excludedTests != [ ]) "(${lib.concatStringsSep "|" excludedTests})";
+      excludedTestsRegex = lib.optionalString (
+        excludedTests != [ ]
+      ) "(${lib.concatStringsSep "|" excludedTests})";
     in
     ''
       runHook preCheck
@@ -121,7 +138,11 @@ stdenv.mkDerivation rec {
       runHook postCheck
     '';
 
-  outputs = [ "bin" "dev" "out" ];
+  outputs = [
+    "bin"
+    "dev"
+    "out"
+  ];
 
   postInstall = ''
     moveToOutput bin "$bin"
