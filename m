From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vtk: 9.2.6 -> 9.3.1
Date: Fri, 29 Dec 2023 06:18:49 +0000
Message-ID: <277465.patch.1f1344a5b6c7@nixpkgs.nixlore.dev>
In-Reply-To: <277465@nixpkgs.nixlore.dev>
References: <277465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277465/commits/1f1344a5b6c7b77c235f4132c559fdac81f665c8
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/vtk/9.x.nix     |   6 +-
 pkgs/development/libraries/vtk/generic.nix | 151 ++++++++++++++-------
 2 files changed, 105 insertions(+), 52 deletions(-)

diff --git a/pkgs/development/libraries/vtk/9.x.nix b/pkgs/development/libraries/vtk/9.x.nix
index 3734c20f0e05..bfad6a219dc2 100644
--- a/pkgs/development/libraries/vtk/9.x.nix
+++ b/pkgs/development/libraries/vtk/9.x.nix
@@ -1,5 +1,5 @@
 import ./generic.nix {
-  majorVersion = "9.2";
-  minorVersion = "6";
-  sourceSha256 = "sha256-BvyNScTlb0mMQPyzilY+2NTsMTWNAQHomI8LtNU53RI=";
+  majorVersion = "9.3";
+  minorVersion = "1";
+  sourceSha256 = "sha256-g1TsCE6g0tw9I9vkJDgjxL/CcDgtDOjWWJOf1QBhyrg=";
 }
diff --git a/pkgs/development/libraries/vtk/generic.nix b/pkgs/development/libraries/vtk/generic.nix
index d131fe173ab8..ea69791a7b2d 100644
--- a/pkgs/development/libraries/vtk/generic.nix
+++ b/pkgs/development/libraries/vtk/generic.nix
@@ -1,12 +1,46 @@
-{ majorVersion, minorVersion, sourceSha256, patchesToFetch ? [] }:
-{ stdenv, lib, fetchurl, cmake, libGLU, libGL, libX11, xorgproto, libXt, libpng, libtiff
-, fetchpatch
-, enableQt ? false, qtx11extras, qttools, qtdeclarative, qtEnv
-, enablePython ? false, python ? throw "vtk: Python support requested, but no python interpreter was given."
-, enableEgl ? false
-# Darwin support
-, AGL, Cocoa, CoreServices, DiskArbitration, IOKit, CFNetwork, Security, GLUT, OpenGL
-, ApplicationServices, CoreText, IOSurface, ImageIO, xpc, libobjc
+{
+  majorVersion,
+  minorVersion,
+  sourceSha256,
+  patchesToFetch ? [ ],
+}:
+{
+  stdenv,
+  lib,
+  fetchurl,
+  cmake,
+  libGLU,
+  libGL,
+  libX11,
+  xorgproto,
+  libXt,
+  libpng,
+  libtiff,
+  fetchpatch,
+  enableQt ? false,
+  qtx11extras,
+  qttools,
+  qtdeclarative,
+  qtEnv,
+  enablePython ? false,
+  python ? throw "vtk: Python support requested, but no python interpreter was given.",
+  enableEgl ? false,
+  # Darwin support
+  AGL,
+  Cocoa,
+  CoreServices,
+  DiskArbitration,
+  IOKit,
+  CFNetwork,
+  Security,
+  GLUT,
+  OpenGL,
+  ApplicationServices,
+  CoreText,
+  IOSurface,
+  ImageIO,
+  xpc,
+  libobjc,
 }:
 
 let
@@ -15,10 +49,9 @@ let
   version = "${majorVersion}.${minorVersion}";
   pythonMajor = lib.substring 0 1 python.pythonVersion;
 
-in stdenv.mkDerivation {
-  pname = "vtk"
-    + optionalString enableEgl "-egl"
-    + optionalString enableQt "-qvtk";
+in
+stdenv.mkDerivation {
+  pname = "vtk" + optionalString enableEgl "-egl" + optionalString enableQt "-qvtk";
   inherit version;
 
   src = fetchurl {
@@ -28,13 +61,24 @@ in stdenv.mkDerivation {
 
   nativeBuildInputs = [ cmake ];
 
-  buildInputs = [ libpng libtiff ]
-    ++ optionals enableQt [ (qtEnv "qvtk-qt-env" [ qtx11extras qttools qtdeclarative ]) ]
+  buildInputs =
+    [
+      libpng
+      libtiff
+    ]
+    ++ optionals enableQt [
+      (qtEnv "qvtk-qt-env" [
+        qtx11extras
+        qttools
+        qtdeclarative
+      ])
+    ]
     ++ optionals stdenv.isLinux [
       libGLU
       xorgproto
       libXt
-    ] ++ optionals stdenv.isDarwin [
+    ]
+    ++ optionals stdenv.isDarwin [
       xpc
       AGL
       Cocoa
@@ -49,26 +93,30 @@ in stdenv.mkDerivation {
       ImageIO
       OpenGL
       GLUT
-    ] ++ optionals enablePython [
-      python
+    ]
+    ++ optionals enablePython [ python ];
+  propagatedBuildInputs =
+    optionals stdenv.isDarwin [ libobjc ]
+    ++ optionals stdenv.isLinux [
+      libX11
+      libGL
     ];
-  propagatedBuildInputs = optionals stdenv.isDarwin [ libobjc ]
-    ++ optionals stdenv.isLinux [ libX11 libGL ];
-    # see https://github.com/NixOS/nixpkgs/pull/178367#issuecomment-1238827254
+  # see https://github.com/NixOS/nixpkgs/pull/178367#issuecomment-1238827254
 
   patches = map fetchpatch patchesToFetch;
 
   # GCC 13: error: 'int64_t' in namespace 'std' does not name a type
-  postPatch = ''
-    sed '1i#include <cstdint>' \
-      -i ThirdParty/libproj/vtklibproj/src/proj_json_streaming_writer.hpp \
-      -i IO/Image/vtkSEPReader.h
-  ''
-  + optionalString stdenv.isDarwin ''
-    sed -i 's|COMMAND vtkHashSource|COMMAND "DYLD_LIBRARY_PATH=''${VTK_BINARY_DIR}/lib" ''${VTK_BINARY_DIR}/bin/vtkHashSource-${majorVersion}|' ./Parallel/Core/CMakeLists.txt
-    sed -i 's/fprintf(output, shift)/fprintf(output, "%s", shift)/' ./ThirdParty/libxml2/vtklibxml2/xmlschemas.c
-    sed -i 's/fprintf(output, shift)/fprintf(output, "%s", shift)/g' ./ThirdParty/libxml2/vtklibxml2/xpath.c
-  '';
+  postPatch =
+    ''
+      sed '1i#include <cstdint>' \
+        -i ThirdParty/libproj/vtklibproj/src/proj_json_streaming_writer.hpp \
+        -i IO/Image/vtkSEPReader.h
+    ''
+    + optionalString stdenv.isDarwin ''
+      sed -i 's|COMMAND vtkHashSource|COMMAND "DYLD_LIBRARY_PATH=''${VTK_BINARY_DIR}/lib" ''${VTK_BINARY_DIR}/bin/vtkHashSource-${majorVersion}|' ./Parallel/Core/CMakeLists.txt
+      sed -i 's/fprintf(output, shift)/fprintf(output, "%s", shift)/' ./ThirdParty/libxml2/vtklibxml2/xmlschemas.c
+      sed -i 's/fprintf(output, shift)/fprintf(output, "%s", shift)/g' ./ThirdParty/libxml2/vtklibxml2/xpath.c
+    '';
 
   dontWrapQtApps = true;
 
@@ -77,23 +125,25 @@ in stdenv.mkDerivation {
   # built and requiring one of the shared objects.
   # At least, we use -fPIC for other packages to be able to use this in shared
   # objects.
-  cmakeFlags = [
-    "-DCMAKE_C_FLAGS=-fPIC"
-    "-DCMAKE_CXX_FLAGS=-fPIC"
-    "-DVTK_MODULE_USE_EXTERNAL_vtkpng=ON"
-    "-DVTK_MODULE_USE_EXTERNAL_vtktiff=1"
-    "-DVTK_MODULE_ENABLE_VTK_RenderingExternal=YES"
-  ] ++ lib.optionals (!stdenv.isDarwin) [
-    "-DOPENGL_INCLUDE_DIR=${libGL}/include"
-    (lib.cmakeBool "VTK_OPENGL_HAS_EGL" enableEgl)
-  ] ++ [
-    "-DCMAKE_INSTALL_LIBDIR=lib"
-    "-DCMAKE_INSTALL_INCLUDEDIR=include"
-    "-DCMAKE_INSTALL_BINDIR=bin"
-    "-DVTK_VERSIONED_INSTALL=OFF"
-  ] ++ optionals enableQt [
-    "-DVTK_GROUP_ENABLE_Qt:STRING=YES"
-  ]
+  cmakeFlags =
+    [
+      "-DCMAKE_C_FLAGS=-fPIC"
+      "-DCMAKE_CXX_FLAGS=-fPIC"
+      "-DVTK_MODULE_USE_EXTERNAL_vtkpng=ON"
+      "-DVTK_MODULE_USE_EXTERNAL_vtktiff=1"
+      "-DVTK_MODULE_ENABLE_VTK_RenderingExternal=YES"
+    ]
+    ++ lib.optionals (!stdenv.isDarwin) [
+      "-DOPENGL_INCLUDE_DIR=${libGL}/include"
+      (lib.cmakeBool "VTK_OPENGL_HAS_EGL" enableEgl)
+    ]
+    ++ [
+      "-DCMAKE_INSTALL_LIBDIR=lib"
+      "-DCMAKE_INSTALL_INCLUDEDIR=include"
+      "-DCMAKE_INSTALL_BINDIR=bin"
+      "-DVTK_VERSIONED_INSTALL=OFF"
+    ]
+    ++ optionals enableQt [ "-DVTK_GROUP_ENABLE_Qt:STRING=YES" ]
     ++ optionals stdenv.isDarwin [ "-DOPENGL_INCLUDE_DIR=${OpenGL}/Library/Frameworks" ]
     ++ optionals enablePython [
       "-DVTK_WRAP_PYTHON:BOOL=ON"
@@ -115,7 +165,10 @@ in stdenv.mkDerivation {
     description = "Open source libraries for 3D computer graphics, image processing and visualization";
     homepage = "https://www.vtk.org/";
     license = licenses.bsd3;
-    maintainers = with maintainers; [ knedlsepp tfmoraes ];
+    maintainers = with maintainers; [
+      knedlsepp
+      tfmoraes
+    ];
     platforms = platforms.unix;
     badPlatforms = optionals enableEgl platforms.darwin;
   };
