From: "ppenguin" <hieronymusv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] freecad-qt6: init (with wayland per default)
Date: Sat, 30 Nov 2024 19:07:40 +0000
Message-ID: <360531.patch.3378e522c4bc@nixpkgs.nixlore.dev>
In-Reply-To: <360531@nixpkgs.nixlore.dev>
References: <360531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360531/commits/3378e522c4bcfcd80033780a2a3bc518f4f3b092
X-GitHub-Login: ppenguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Includes following changes:

- remove duplicates with freecad (Qt5)
- refactor to use one derivation for both Qt5 and Qt6 builds
- add py-slvs (runtime dep for ondsel assy solver) -> will also fix
freecad (Qt5) upon merge
---
 pkgs/by-name/fr/freecad/package.nix | 134 +++++++++++++++++-----------
 pkgs/top-level/all-packages.nix     |   1 +
 2 files changed, 82 insertions(+), 53 deletions(-)

diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
index 2bb537ad1c17..642c2fdf55a4 100644
--- a/pkgs/by-name/fr/freecad/package.nix
+++ b/pkgs/by-name/fr/freecad/package.nix
@@ -21,6 +21,7 @@
   ninja,
   ode,
   opencascade-occt_7_6,
+  opencascade-occt,
   pkg-config,
   python311Packages,
   spaceNavSupport ? stdenv.hostPlatform.isLinux,
@@ -33,19 +34,11 @@
   yaml-cpp,
   zlib,
   withWayland ? false,
+  qtVersion ? 5,
+  qt5,
+  qt6,
 }:
 let
-  opencascade-occt = opencascade-occt_7_6;
-  inherit (libsForQt5)
-    qtbase
-    qttools
-    qtwebengine
-    qtx11extras
-    qtxmlpatterns
-    soqt
-    wrapQtAppsHook
-    ;
-  inherit (libsForQt5.qt5) qtwayland;
   inherit (python311Packages)
     boost
     gitpython
@@ -53,14 +46,17 @@ let
     matplotlib
     pivy
     ply
+    py-slvs
     pybind11
     pycollada
     pyside2
     pyside2-tools
+    pyside6
     python
     pyyaml
     scipy
     shiboken2
+    shiboken6
     ;
   freecad-utils = callPackage ./freecad-utils.nix { };
 in
@@ -77,24 +73,28 @@ freecad-utils.makeCustomizable (
       fetchSubmodules = true;
     };
 
-    nativeBuildInputs = [
-      cmake
-      ninja
-      pkg-config
-      pyside2-tools
-      gfortran
-      wrapQtAppsHook
-      wrapGAppsHook3
-    ];
+    nativeBuildInputs =
+      [
+        cmake
+        ninja
+        pkg-config
+        gfortran
+        wrapGAppsHook3
+      ]
+      ++ lib.optionals (qtVersion == 5) [
+        pyside2-tools
+        qt5.wrapQtAppsHook
+      ]
+      ++ lib.optionals (qtVersion == 6) [ qt6.wrapQtAppsHook ];
 
     buildInputs =
       [
-        gitpython # for addon manager
         boost
         coin3d
         doxygen
         eigen
         fmt
+        gitpython # for addon manager
         gts
         hdf5
         libGLU
@@ -104,36 +104,48 @@ freecad-utils.makeCustomizable (
         medfile
         mpi
         ode
-        opencascade-occt
         pivy
         ply # for openSCAD file support
+        py-slvs
         pybind11
         pycollada
-        pyside2
-        pyside2-tools
         python
         pyyaml # (at least for) PyrateWorkbench
-        qtbase
-        qttools
-        qtwayland
-        qtwebengine
-        qtxmlpatterns
         scipy
-        shiboken2
-        soqt
         swig
         vtk
         xercesc
         yaml-cpp
         zlib
       ]
-      ++ lib.optionals spaceNavSupport [
-        libspnav
-        qtx11extras
+      ++ lib.optionals (qtVersion == 5) [
+        libsForQt5.soqt
+        opencascade-occt_7_6
+        pyside2
+        pyside2-tools
+        shiboken2
+        qt5.qtbase
+        qt5.qttools
+        qt5.qtwayland
+        qt5.qtwebengine
+        qt5.qtxmlpatterns
+      ]
+      ++ lib.optionals (qtVersion == 6) [
+        opencascade-occt
+        pyside6
+        shiboken6
+        qt6.qtbase
+        qt6.qtsvg
+        qt6.qttools
+        qt6.qtwayland
+        qt6.qtwebengine
       ]
       ++ lib.optionals ifcSupport [
         ifcopenshell
-      ];
+      ]
+      ++ lib.optionals spaceNavSupport (
+        [ libspnav ] ++ lib.optionals (qtVersion == 5) [ libsForQt5.qtx11extras ]
+      );
 
     patches = [
       ./0001-NIXOS-don-t-ignore-PYTHONPATH.patch
@@ -141,24 +153,40 @@ freecad-utils.makeCustomizable (
       ./0003-Gui-take-in-account-module-path-argument.patch
     ];
 
-    cmakeFlags = [
-      "-Wno-dev" # turns off warnings which otherwise makes it hard to see what is going on
-      "-DBUILD_FLAT_MESH:BOOL=ON"
-      "-DBUILD_QT5=ON"
-      "-DBUILD_DRAWING=ON"
-      "-DBUILD_FLAT_MESH:BOOL=ON"
-      "-DINSTALL_TO_SITEPACKAGES=OFF"
-      "-DFREECAD_USE_PYBIND11=ON"
-      "-DSHIBOKEN_INCLUDE_DIR=${shiboken2}/include"
-      "-DSHIBOKEN_LIBRARY=Shiboken2::libshiboken"
-      (
-        "-DPYSIDE_INCLUDE_DIR=${pyside2}/include"
-        + ";${pyside2}/include/PySide2/QtCore"
-        + ";${pyside2}/include/PySide2/QtWidgets"
-        + ";${pyside2}/include/PySide2/QtGui"
-      )
-      "-DPYSIDE_LIBRARY=PySide2::pyside2"
-    ];
+    cmakeFlags =
+      [
+        "-Wno-dev" # turns off warnings which otherwise makes it hard to see what is going on
+        "-DBUILD_FLAT_MESH:BOOL=ON"
+        "-DBUILD_DRAWING=ON"
+        "-DBUILD_FLAT_MESH:BOOL=ON"
+        "-DINSTALL_TO_SITEPACKAGES=OFF"
+        "-DFREECAD_USE_PYBIND11=ON"
+      ]
+      ++ lib.optionals (qtVersion == 5) [
+        "-DBUILD_QT5=ON"
+        "-DSHIBOKEN_INCLUDE_DIR=${shiboken2}/include"
+        "-DSHIBOKEN_LIBRARY=Shiboken2::libshiboken"
+        (
+          "-DPYSIDE_INCLUDE_DIR=${pyside2}/include"
+          + ";${pyside2}/include/PySide2/QtCore"
+          + ";${pyside2}/include/PySide2/QtWidgets"
+          + ";${pyside2}/include/PySide2/QtGui"
+        )
+        "-DPYSIDE_LIBRARY=PySide2::pyside2"
+      ]
+      ++ lib.optionals (qtVersion == 6) [
+        "-DBUILD_QT5=OFF"
+        "-DBUILD_QT6=ON"
+        "-DSHIBOKEN_INCLUDE_DIR=${shiboken6}/include"
+        "-DSHIBOKEN_LIBRARY=Shiboken6::libshiboken"
+        (
+          "-DPYSIDE_INCLUDE_DIR=${pyside6}/include"
+          + ";${pyside6}/include/PySide6/QtCore"
+          + ";${pyside6}/include/PySide6/QtWidgets"
+          + ";${pyside6}/include/PySide6/QtGui"
+        )
+        "-DPYSIDE_LIBRARY=PySide6::pyside6"
+      ];
 
     # This should work on both x86_64, and i686 linux
     preBuild = ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index db392a2b84ea..2f320fcbd6d9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16129,6 +16129,7 @@ with pkgs;
   flightgear = libsForQt5.callPackage ../games/flightgear { };
 
   freecad-wayland = freecad.override { withWayland = true; };
+  freecad-qt6 = freecad.override { withWayland = true; qtVersion = 6; };
 
   freeciv = callPackage ../games/freeciv {
     sdl2Client = false;
