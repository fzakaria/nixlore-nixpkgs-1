From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vtk: 9.2.6 -> 9.4.2
Date: Sat, 10 May 2025 18:55:55 +0000
Message-ID: <405962.patch.b0c5f7395fd5@nixpkgs.nixlore.dev>
In-Reply-To: <405962@nixpkgs.nixlore.dev>
References: <405962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405962/commits/b0c5f7395fd57ef6799cb8a0d12ae09b8953835b
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/vtk/9.x.nix     |  6 ++---
 pkgs/development/libraries/vtk/generic.nix | 31 ++++++++++------------
 2 files changed, 17 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/libraries/vtk/9.x.nix b/pkgs/development/libraries/vtk/9.x.nix
index 3734c20f0e05..f7c82bc56b02 100644
--- a/pkgs/development/libraries/vtk/9.x.nix
+++ b/pkgs/development/libraries/vtk/9.x.nix
@@ -1,5 +1,5 @@
 import ./generic.nix {
-  majorVersion = "9.2";
-  minorVersion = "6";
-  sourceSha256 = "sha256-BvyNScTlb0mMQPyzilY+2NTsMTWNAQHomI8LtNU53RI=";
+  majorVersion = "9.4";
+  minorVersion = "2";
+  sourceSha256 = "sha256-NsmODalrsSow/lNwgJeqlJLntm1cOzZuHI3CUeKFagI=";
 }
diff --git a/pkgs/development/libraries/vtk/generic.nix b/pkgs/development/libraries/vtk/generic.nix
index 60b7ae238b83..43cec81beec2 100644
--- a/pkgs/development/libraries/vtk/generic.nix
+++ b/pkgs/development/libraries/vtk/generic.nix
@@ -28,14 +28,11 @@
 }:
 
 let
-  inherit (lib) optionalString optionals;
-
   version = "${majorVersion}.${minorVersion}";
   pythonMajor = lib.substring 0 1 python.pythonVersion;
-
 in
 stdenv.mkDerivation {
-  pname = "vtk" + optionalString enableEgl "-egl" + optionalString enableQt "-qvtk";
+  pname = "vtk" + lib.optionalString enableEgl "-egl" + lib.optionalString enableQt "-qvtk";
   inherit version;
 
   src = fetchurl {
@@ -50,22 +47,22 @@ stdenv.mkDerivation {
       libpng
       libtiff
     ]
-    ++ optionals enableQt [
+    ++ lib.optionals enableQt [
       (qtEnv "qvtk-qt-env" [
         qtx11extras
         qttools
         qtdeclarative
       ])
     ]
-    ++ optionals stdenv.hostPlatform.isLinux [
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
       libGLU
       xorgproto
       libXt
     ]
-    ++ optionals enablePython [
+    ++ lib.optionals enablePython [
       python
     ];
-  propagatedBuildInputs = optionals stdenv.hostPlatform.isLinux [
+  propagatedBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     libX11
     libGL
   ];
@@ -80,7 +77,7 @@ stdenv.mkDerivation {
         -i ThirdParty/libproj/vtklibproj/src/proj_json_streaming_writer.hpp \
         -i IO/Image/vtkSEPReader.h
     ''
-    + optionalString stdenv.hostPlatform.isDarwin ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
       sed -i 's|COMMAND vtkHashSource|COMMAND "DYLD_LIBRARY_PATH=''${VTK_BINARY_DIR}/lib" ''${VTK_BINARY_DIR}/bin/vtkHashSource-${majorVersion}|' ./Parallel/Core/CMakeLists.txt
       sed -i 's/fprintf(output, shift)/fprintf(output, "%s", shift)/' ./ThirdParty/libxml2/vtklibxml2/xmlschemas.c
       sed -i 's/fprintf(output, shift)/fprintf(output, "%s", shift)/g' ./ThirdParty/libxml2/vtklibxml2/xpath.c
@@ -111,10 +108,10 @@ stdenv.mkDerivation {
       "-DCMAKE_INSTALL_BINDIR=bin"
       "-DVTK_VERSIONED_INSTALL=OFF"
     ]
-    ++ optionals enableQt [
+    ++ lib.optionals enableQt [
       "-DVTK_GROUP_ENABLE_Qt:STRING=YES"
     ]
-    ++ optionals enablePython [
+    ++ lib.optionals enablePython [
       "-DVTK_WRAP_PYTHON:BOOL=ON"
       "-DVTK_PYTHON_VERSION:STRING=${pythonMajor}"
     ];
@@ -128,21 +125,21 @@ stdenv.mkDerivation {
         "-Wno-error=incompatible-pointer-types";
   };
 
-  postInstall = optionalString enablePython ''
+  postInstall = lib.optionalString enablePython ''
     substitute \
       ${./vtk.egg-info} \
       $out/${python.sitePackages}/vtk-${version}.egg-info \
       --subst-var-by VTK_VER "${version}"
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Open source libraries for 3D computer graphics, image processing and visualization";
     homepage = "https://www.vtk.org/";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [
       tfmoraes
     ];
-    platforms = platforms.unix;
-    badPlatforms = optionals enableEgl platforms.darwin;
+    platforms = lib.platforms.unix;
+    badPlatforms = lib.optionals enableEgl lib.platforms.darwin;
   };
 }
