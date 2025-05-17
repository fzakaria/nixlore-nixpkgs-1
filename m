From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] vtk: move generic.nix to default.nix
Date: Sat, 17 May 2025 12:10:10 +0000
Message-ID: <407910.patch.d56dedd10830@nixpkgs.nixlore.dev>
In-Reply-To: <407910@nixpkgs.nixlore.dev>
References: <407910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407910/commits/d56dedd10830e7c0d09148365a6dbddfaee25aba
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/vtk/9.x.nix     |   5 -
 pkgs/development/libraries/vtk/default.nix | 142 ++++++++++++++++++++
 pkgs/development/libraries/vtk/generic.nix | 148 ---------------------
 pkgs/top-level/all-packages.nix            |   2 +-
 4 files changed, 143 insertions(+), 154 deletions(-)
 delete mode 100644 pkgs/development/libraries/vtk/9.x.nix
 create mode 100644 pkgs/development/libraries/vtk/default.nix
 delete mode 100644 pkgs/development/libraries/vtk/generic.nix

diff --git a/pkgs/development/libraries/vtk/9.x.nix b/pkgs/development/libraries/vtk/9.x.nix
deleted file mode 100644
index 3734c20f0e05..000000000000
--- a/pkgs/development/libraries/vtk/9.x.nix
+++ /dev/null
@@ -1,5 +0,0 @@
-import ./generic.nix {
-  majorVersion = "9.2";
-  minorVersion = "6";
-  sourceSha256 = "sha256-BvyNScTlb0mMQPyzilY+2NTsMTWNAQHomI8LtNU53RI=";
-}
diff --git a/pkgs/development/libraries/vtk/default.nix b/pkgs/development/libraries/vtk/default.nix
new file mode 100644
index 000000000000..d20e59c756a0
--- /dev/null
+++ b/pkgs/development/libraries/vtk/default.nix
@@ -0,0 +1,142 @@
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
+}:
+
+let
+  inherit (lib) optionalString optionals;
+
+  version = "9.2.6";
+  pythonMajor = lib.substring 0 1 python.pythonVersion;
+
+in
+stdenv.mkDerivation {
+  pname = "vtk" + optionalString enableEgl "-egl" + optionalString enableQt "-qvtk";
+  inherit version;
+
+  src = fetchurl {
+    url = "https://www.vtk.org/files/release/9.2/VTK-9.2.6.tar.gz";
+    sha256 = "sha256-BvyNScTlb0mMQPyzilY+2NTsMTWNAQHomI8LtNU53RI=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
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
+    ++ optionals stdenv.hostPlatform.isLinux [
+      libGLU
+      xorgproto
+      libXt
+    ]
+    ++ optionals enablePython [
+      python
+    ];
+  propagatedBuildInputs = optionals stdenv.hostPlatform.isLinux [
+    libX11
+    libGL
+  ];
+  # see https://github.com/NixOS/nixpkgs/pull/178367#issuecomment-1238827254
+
+  patches = map fetchpatch patchesToFetch;
+
+  # GCC 13: error: 'int64_t' in namespace 'std' does not name a type
+  postPatch =
+    ''
+      sed '1i#include <cstdint>' \
+        -i ThirdParty/libproj/vtklibproj/src/proj_json_streaming_writer.hpp \
+        -i IO/Image/vtkSEPReader.h
+    ''
+    + optionalString stdenv.hostPlatform.isDarwin ''
+      sed -i 's|COMMAND vtkHashSource|COMMAND "DYLD_LIBRARY_PATH=''${VTK_BINARY_DIR}/lib" ''${VTK_BINARY_DIR}/bin/vtkHashSource-${majorVersion}|' ./Parallel/Core/CMakeLists.txt
+      sed -i 's/fprintf(output, shift)/fprintf(output, "%s", shift)/' ./ThirdParty/libxml2/vtklibxml2/xmlschemas.c
+      sed -i 's/fprintf(output, shift)/fprintf(output, "%s", shift)/g' ./ThirdParty/libxml2/vtklibxml2/xpath.c
+    '';
+
+  dontWrapQtApps = true;
+
+  # Shared libraries don't work, because of rpath troubles with the current
+  # nixpkgs cmake approach. It wants to call a binary at build time, just
+  # built and requiring one of the shared objects.
+  # At least, we use -fPIC for other packages to be able to use this in shared
+  # objects.
+  cmakeFlags =
+    [
+      "-DCMAKE_C_FLAGS=-fPIC"
+      "-DCMAKE_CXX_FLAGS=-fPIC"
+      "-DVTK_MODULE_USE_EXTERNAL_vtkpng=ON"
+      "-DVTK_MODULE_USE_EXTERNAL_vtktiff=1"
+      "-DVTK_MODULE_ENABLE_VTK_RenderingExternal=YES"
+    ]
+    ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+      "-DOPENGL_INCLUDE_DIR=${lib.getInclude libGL}/include"
+      (lib.cmakeBool "VTK_OPENGL_HAS_EGL" enableEgl)
+    ]
+    ++ [
+      "-DCMAKE_INSTALL_LIBDIR=lib"
+      "-DCMAKE_INSTALL_INCLUDEDIR=include"
+      "-DCMAKE_INSTALL_BINDIR=bin"
+      "-DVTK_VERSIONED_INSTALL=OFF"
+    ]
+    ++ optionals enableQt [
+      "-DVTK_GROUP_ENABLE_Qt:STRING=YES"
+    ]
+    ++ optionals enablePython [
+      "-DVTK_WRAP_PYTHON:BOOL=ON"
+      "-DVTK_PYTHON_VERSION:STRING=${pythonMajor}"
+    ];
+
+  env = {
+    # Lots of warnings in vendored code…
+    NIX_CFLAGS_COMPILE =
+      if stdenv.cc.isClang then
+        "-Wno-error=incompatible-function-pointer-types"
+      else
+        "-Wno-error=incompatible-pointer-types";
+  };
+
+  postInstall = optionalString enablePython ''
+    substitute \
+      ${./vtk.egg-info} \
+      $out/${python.sitePackages}/vtk-${version}.egg-info \
+      --subst-var-by VTK_VER "${version}"
+  '';
+
+  meta = with lib; {
+    description = "Open source libraries for 3D computer graphics, image processing and visualization";
+    homepage = "https://www.vtk.org/";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [
+      tfmoraes
+    ];
+    platforms = platforms.unix;
+    badPlatforms = optionals enableEgl platforms.darwin;
+  };
+}
diff --git a/pkgs/development/libraries/vtk/generic.nix b/pkgs/development/libraries/vtk/generic.nix
deleted file mode 100644
index 60b7ae238b83..000000000000
--- a/pkgs/development/libraries/vtk/generic.nix
+++ /dev/null
@@ -1,148 +0,0 @@
-{
-  majorVersion,
-  minorVersion,
-  sourceSha256,
-  patchesToFetch ? [ ],
-}:
-{
-  stdenv,
-  lib,
-  fetchurl,
-  cmake,
-  libGLU,
-  libGL,
-  libX11,
-  xorgproto,
-  libXt,
-  libpng,
-  libtiff,
-  fetchpatch,
-  enableQt ? false,
-  qtx11extras,
-  qttools,
-  qtdeclarative,
-  qtEnv,
-  enablePython ? false,
-  python ? throw "vtk: Python support requested, but no python interpreter was given.",
-  enableEgl ? false,
-}:
-
-let
-  inherit (lib) optionalString optionals;
-
-  version = "${majorVersion}.${minorVersion}";
-  pythonMajor = lib.substring 0 1 python.pythonVersion;
-
-in
-stdenv.mkDerivation {
-  pname = "vtk" + optionalString enableEgl "-egl" + optionalString enableQt "-qvtk";
-  inherit version;
-
-  src = fetchurl {
-    url = "https://www.vtk.org/files/release/${majorVersion}/VTK-${version}.tar.gz";
-    sha256 = sourceSha256;
-  };
-
-  nativeBuildInputs = [ cmake ];
-
-  buildInputs =
-    [
-      libpng
-      libtiff
-    ]
-    ++ optionals enableQt [
-      (qtEnv "qvtk-qt-env" [
-        qtx11extras
-        qttools
-        qtdeclarative
-      ])
-    ]
-    ++ optionals stdenv.hostPlatform.isLinux [
-      libGLU
-      xorgproto
-      libXt
-    ]
-    ++ optionals enablePython [
-      python
-    ];
-  propagatedBuildInputs = optionals stdenv.hostPlatform.isLinux [
-    libX11
-    libGL
-  ];
-  # see https://github.com/NixOS/nixpkgs/pull/178367#issuecomment-1238827254
-
-  patches = map fetchpatch patchesToFetch;
-
-  # GCC 13: error: 'int64_t' in namespace 'std' does not name a type
-  postPatch =
-    ''
-      sed '1i#include <cstdint>' \
-        -i ThirdParty/libproj/vtklibproj/src/proj_json_streaming_writer.hpp \
-        -i IO/Image/vtkSEPReader.h
-    ''
-    + optionalString stdenv.hostPlatform.isDarwin ''
-      sed -i 's|COMMAND vtkHashSource|COMMAND "DYLD_LIBRARY_PATH=''${VTK_BINARY_DIR}/lib" ''${VTK_BINARY_DIR}/bin/vtkHashSource-${majorVersion}|' ./Parallel/Core/CMakeLists.txt
-      sed -i 's/fprintf(output, shift)/fprintf(output, "%s", shift)/' ./ThirdParty/libxml2/vtklibxml2/xmlschemas.c
-      sed -i 's/fprintf(output, shift)/fprintf(output, "%s", shift)/g' ./ThirdParty/libxml2/vtklibxml2/xpath.c
-    '';
-
-  dontWrapQtApps = true;
-
-  # Shared libraries don't work, because of rpath troubles with the current
-  # nixpkgs cmake approach. It wants to call a binary at build time, just
-  # built and requiring one of the shared objects.
-  # At least, we use -fPIC for other packages to be able to use this in shared
-  # objects.
-  cmakeFlags =
-    [
-      "-DCMAKE_C_FLAGS=-fPIC"
-      "-DCMAKE_CXX_FLAGS=-fPIC"
-      "-DVTK_MODULE_USE_EXTERNAL_vtkpng=ON"
-      "-DVTK_MODULE_USE_EXTERNAL_vtktiff=1"
-      "-DVTK_MODULE_ENABLE_VTK_RenderingExternal=YES"
-    ]
-    ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
-      "-DOPENGL_INCLUDE_DIR=${lib.getInclude libGL}/include"
-      (lib.cmakeBool "VTK_OPENGL_HAS_EGL" enableEgl)
-    ]
-    ++ [
-      "-DCMAKE_INSTALL_LIBDIR=lib"
-      "-DCMAKE_INSTALL_INCLUDEDIR=include"
-      "-DCMAKE_INSTALL_BINDIR=bin"
-      "-DVTK_VERSIONED_INSTALL=OFF"
-    ]
-    ++ optionals enableQt [
-      "-DVTK_GROUP_ENABLE_Qt:STRING=YES"
-    ]
-    ++ optionals enablePython [
-      "-DVTK_WRAP_PYTHON:BOOL=ON"
-      "-DVTK_PYTHON_VERSION:STRING=${pythonMajor}"
-    ];
-
-  env = {
-    # Lots of warnings in vendored code…
-    NIX_CFLAGS_COMPILE =
-      if stdenv.cc.isClang then
-        "-Wno-error=incompatible-function-pointer-types"
-      else
-        "-Wno-error=incompatible-pointer-types";
-  };
-
-  postInstall = optionalString enablePython ''
-    substitute \
-      ${./vtk.egg-info} \
-      $out/${python.sitePackages}/vtk-${version}.egg-info \
-      --subst-var-by VTK_VER "${version}"
-  '';
-
-  meta = with lib; {
-    description = "Open source libraries for 3D computer graphics, image processing and visualization";
-    homepage = "https://www.vtk.org/";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [
-      tfmoraes
-    ];
-    platforms = platforms.unix;
-    badPlatforms = optionals enableEgl platforms.darwin;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1719cf98dbf1..8efa62cef509 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9740,7 +9740,7 @@ with pkgs;
     wine = wineWowPackages.staging;
   };
 
-  vtk_9 = libsForQt5.callPackage ../development/libraries/vtk/9.x.nix {
+  vtk_9 = libsForQt5.callPackage ../development/libraries/vtk {
     stdenv = if stdenv.cc.isClang then llvmPackages_17.stdenv else stdenv;
   };
 
