From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] freecad: reformat with nixfmt
Date: Sat, 30 Nov 2024 19:07:39 +0000
Message-ID: <360531.patch.7de50b4362a5@nixpkgs.nixlore.dev>
In-Reply-To: <360531@nixpkgs.nixlore.dev>
References: <360531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360531/commits/7de50b4362a565ed51bfc9d3d007cba33ac4a7b3
X-GitHub-Login: ppenguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freecad/package.nix | 323 ++++++++++++++--------------
 1 file changed, 162 insertions(+), 161 deletions(-)

diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
index b49ce1dc51a6..2bb537ad1c17 100644
--- a/pkgs/by-name/fr/freecad/package.nix
+++ b/pkgs/by-name/fr/freecad/package.nix
@@ -1,37 +1,38 @@
-{ lib
-, callPackage
-, cmake
-, coin3d
-, doxygen
-, eigen
-, fetchFromGitHub
-, fmt
-, gfortran
-, gts
-, hdf5
-, libf2c
-, libGLU
-, libredwg
-, libsForQt5
-, libspnav
-, libXmu
-, medfile
-, mpi
-, ninja
-, ode
-, opencascade-occt_7_6
-, pkg-config
-, python311Packages
-, spaceNavSupport ? stdenv.hostPlatform.isLinux
-, ifcSupport ? false
-, stdenv
-, swig
-, vtk
-, wrapGAppsHook3
-, xercesc
-, yaml-cpp
-, zlib
-, withWayland ? false
+{
+  lib,
+  callPackage,
+  cmake,
+  coin3d,
+  doxygen,
+  eigen,
+  fetchFromGitHub,
+  fmt,
+  gfortran,
+  gts,
+  hdf5,
+  libf2c,
+  libGLU,
+  libredwg,
+  libsForQt5,
+  libspnav,
+  libXmu,
+  medfile,
+  mpi,
+  ninja,
+  ode,
+  opencascade-occt_7_6,
+  pkg-config,
+  python311Packages,
+  spaceNavSupport ? stdenv.hostPlatform.isLinux,
+  ifcSupport ? false,
+  stdenv,
+  swig,
+  vtk,
+  wrapGAppsHook3,
+  xercesc,
+  yaml-cpp,
+  zlib,
+  withWayland ? false,
 }:
 let
   opencascade-occt = opencascade-occt_7_6;
@@ -63,146 +64,146 @@ let
     ;
   freecad-utils = callPackage ./freecad-utils.nix { };
 in
-freecad-utils.makeCustomizable (stdenv.mkDerivation (finalAttrs: {
-  pname = "freecad";
-  version = "1.0.0";
+freecad-utils.makeCustomizable (
+  stdenv.mkDerivation (finalAttrs: {
+    pname = "freecad";
+    version = "1.0.0";
 
-  src = fetchFromGitHub {
-    owner = "FreeCAD";
-    repo = "FreeCAD";
-    rev = finalAttrs.version;
-    hash = "sha256-u7RYSImUMAgKaAQSAGCFha++RufpZ/QuHAirbSFOUCI=";
-    fetchSubmodules = true;
-  };
+    src = fetchFromGitHub {
+      owner = "FreeCAD";
+      repo = "FreeCAD";
+      rev = finalAttrs.version;
+      hash = "sha256-u7RYSImUMAgKaAQSAGCFha++RufpZ/QuHAirbSFOUCI=";
+      fetchSubmodules = true;
+    };
 
-  nativeBuildInputs = [
-    cmake
-    ninja
-    pkg-config
-    pyside2-tools
-    gfortran
-    wrapQtAppsHook
-    wrapGAppsHook3
-  ];
-
-  buildInputs =
-    [
-      gitpython # for addon manager
-      boost
-      coin3d
-      doxygen
-      eigen
-      fmt
-      gts
-      hdf5
-      libGLU
-      libXmu
-      libf2c
-      matplotlib
-      medfile
-      mpi
-      ode
-      opencascade-occt
-      pivy
-      ply # for openSCAD file support
-      pybind11
-      pycollada
-      pyside2
+    nativeBuildInputs = [
+      cmake
+      ninja
+      pkg-config
       pyside2-tools
-      python
-      pyyaml # (at least for) PyrateWorkbench
-      qtbase
-      qttools
-      qtwayland
-      qtwebengine
-      qtxmlpatterns
-      scipy
-      shiboken2
-      soqt
-      swig
-      vtk
-      xercesc
-      yaml-cpp
-      zlib
-    ]
-    ++ lib.optionals spaceNavSupport [
-      libspnav
-      qtx11extras
-    ]
-    ++ lib.optionals ifcSupport [
-      ifcopenshell
+      gfortran
+      wrapQtAppsHook
+      wrapGAppsHook3
     ];
 
-  patches = [
-    ./0001-NIXOS-don-t-ignore-PYTHONPATH.patch
-    ./0002-FreeCad-OndselSolver-pkgconfig.patch
-    ./0003-Gui-take-in-account-module-path-argument.patch
-  ];
+    buildInputs =
+      [
+        gitpython # for addon manager
+        boost
+        coin3d
+        doxygen
+        eigen
+        fmt
+        gts
+        hdf5
+        libGLU
+        libXmu
+        libf2c
+        matplotlib
+        medfile
+        mpi
+        ode
+        opencascade-occt
+        pivy
+        ply # for openSCAD file support
+        pybind11
+        pycollada
+        pyside2
+        pyside2-tools
+        python
+        pyyaml # (at least for) PyrateWorkbench
+        qtbase
+        qttools
+        qtwayland
+        qtwebengine
+        qtxmlpatterns
+        scipy
+        shiboken2
+        soqt
+        swig
+        vtk
+        xercesc
+        yaml-cpp
+        zlib
+      ]
+      ++ lib.optionals spaceNavSupport [
+        libspnav
+        qtx11extras
+      ]
+      ++ lib.optionals ifcSupport [
+        ifcopenshell
+      ];
+
+    patches = [
+      ./0001-NIXOS-don-t-ignore-PYTHONPATH.patch
+      ./0002-FreeCad-OndselSolver-pkgconfig.patch
+      ./0003-Gui-take-in-account-module-path-argument.patch
+    ];
 
-  cmakeFlags = [
-    "-Wno-dev" # turns off warnings which otherwise makes it hard to see what is going on
-    "-DBUILD_FLAT_MESH:BOOL=ON"
-    "-DBUILD_QT5=ON"
-    "-DBUILD_DRAWING=ON"
-    "-DBUILD_FLAT_MESH:BOOL=ON"
-    "-DINSTALL_TO_SITEPACKAGES=OFF"
-    "-DFREECAD_USE_PYBIND11=ON"
-    "-DSHIBOKEN_INCLUDE_DIR=${shiboken2}/include"
-    "-DSHIBOKEN_LIBRARY=Shiboken2::libshiboken"
-    (
-      "-DPYSIDE_INCLUDE_DIR=${pyside2}/include"
-      + ";${pyside2}/include/PySide2/QtCore"
-      + ";${pyside2}/include/PySide2/QtWidgets"
-      + ";${pyside2}/include/PySide2/QtGui"
-    )
-    "-DPYSIDE_LIBRARY=PySide2::pyside2"
-  ];
+    cmakeFlags = [
+      "-Wno-dev" # turns off warnings which otherwise makes it hard to see what is going on
+      "-DBUILD_FLAT_MESH:BOOL=ON"
+      "-DBUILD_QT5=ON"
+      "-DBUILD_DRAWING=ON"
+      "-DBUILD_FLAT_MESH:BOOL=ON"
+      "-DINSTALL_TO_SITEPACKAGES=OFF"
+      "-DFREECAD_USE_PYBIND11=ON"
+      "-DSHIBOKEN_INCLUDE_DIR=${shiboken2}/include"
+      "-DSHIBOKEN_LIBRARY=Shiboken2::libshiboken"
+      (
+        "-DPYSIDE_INCLUDE_DIR=${pyside2}/include"
+        + ";${pyside2}/include/PySide2/QtCore"
+        + ";${pyside2}/include/PySide2/QtWidgets"
+        + ";${pyside2}/include/PySide2/QtGui"
+      )
+      "-DPYSIDE_LIBRARY=PySide2::pyside2"
+    ];
 
-  # This should work on both x86_64, and i686 linux
-  preBuild = ''
-    export NIX_LDFLAGS="-L${gfortran.cc.lib}/lib64 -L${gfortran.cc.lib}/lib $NIX_LDFLAGS";
-  '';
+    # This should work on both x86_64, and i686 linux
+    preBuild = ''
+      export NIX_LDFLAGS="-L${gfortran.cc.lib}/lib64 -L${gfortran.cc.lib}/lib $NIX_LDFLAGS";
+    '';
 
-  preConfigure = ''
-    qtWrapperArgs+=(--prefix PYTHONPATH : "$PYTHONPATH")
-  '';
+    preConfigure = ''
+      qtWrapperArgs+=(--prefix PYTHONPATH : "$PYTHONPATH")
+    '';
 
-  qtWrapperArgs =
-    [
+    qtWrapperArgs = [
       "--set COIN_GL_NO_CURRENT_CONTEXT_CHECK 1"
       "--prefix PATH : ${libredwg}/bin"
-    ]
-    ++ lib.optionals (!withWayland) [ "--set QT_QPA_PLATFORM xcb" ];
+    ] ++ lib.optionals (!withWayland) [ "--set QT_QPA_PLATFORM xcb" ];
 
-  postFixup = ''
-    mv $out/share/doc $out
-    ln -s $out/bin/FreeCAD $out/bin/freecad
-    ln -s $out/bin/FreeCADCmd $out/bin/freecadcmd
-  '';
+    postFixup = ''
+      mv $out/share/doc $out
+      ln -s $out/bin/FreeCAD $out/bin/freecad
+      ln -s $out/bin/FreeCADCmd $out/bin/freecadcmd
+    '';
 
-  passthru.tests = callPackage ./tests {};
+    passthru.tests = callPackage ./tests { };
 
-  meta = {
-    homepage = "https://www.freecad.org";
-    description = "General purpose Open Source 3D CAD/MCAD/CAx/CAE/PLM modeler";
-    longDescription = ''
-      FreeCAD is an open-source parametric 3D modeler made primarily to design
-      real-life objects of any size. Parametric modeling allows you to easily
-      modify your design by going back into your model history and changing its
-      parameters.
+    meta = {
+      homepage = "https://www.freecad.org";
+      description = "General purpose Open Source 3D CAD/MCAD/CAx/CAE/PLM modeler";
+      longDescription = ''
+        FreeCAD is an open-source parametric 3D modeler made primarily to design
+        real-life objects of any size. Parametric modeling allows you to easily
+        modify your design by going back into your model history and changing its
+        parameters.
 
-      FreeCAD allows you to sketch geometry constrained 2D shapes and use them
-      as a base to build other objects. It contains many components to adjust
-      dimensions or extract design details from 3D models to create high quality
-      production ready drawings.
+        FreeCAD allows you to sketch geometry constrained 2D shapes and use them
+        as a base to build other objects. It contains many components to adjust
+        dimensions or extract design details from 3D models to create high quality
+        production ready drawings.
 
-      FreeCAD is designed to fit a wide range of uses including product design,
-      mechanical engineering and architecture. Whether you are a hobbyist, a
-      programmer, an experienced CAD user, a student or a teacher, you will feel
-      right at home with FreeCAD.
-    '';
-    license = lib.licenses.lgpl2Plus;
-    maintainers = with lib.maintainers; [ srounce ];
-    platforms = lib.platforms.linux;
-  };
-}))
+        FreeCAD is designed to fit a wide range of uses including product design,
+        mechanical engineering and architecture. Whether you are a hobbyist, a
+        programmer, an experienced CAD user, a student or a teacher, you will feel
+        right at home with FreeCAD.
+      '';
+      license = lib.licenses.lgpl2Plus;
+      maintainers = with lib.maintainers; [ srounce ];
+      platforms = lib.platforms.linux;
+    };
+  })
+)
