From: "fr33zing" <fr33zing@none.none>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freecad-realthunder: init at 2023.01.31
Date: Mon, 11 Dec 2023 14:33:58 +0000
Message-ID: <273555.patch.b9ea164053ef@nixpkgs.nixlore.dev>
In-Reply-To: <273555@nixpkgs.nixlore.dev>
References: <273555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273555/commits/b9ea164053ef335414ac045000b7a93ae42e0b3b
X-GitHub-Login: fr33zing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

realthunder's link branch offers a lot of improvements, including a fix for the "topological naming problem"
---
 ...-realthunder-don-t-ignore-PYTHONPATH.patch |  50 +++++
 .../applications/graphics/freecad/default.nix | 194 +-----------------
 .../applications/graphics/freecad/generic.nix | 181 ++++++++++++++++
 .../graphics/freecad/realthunder.nix          |   8 +
 pkgs/top-level/all-packages.nix               |  18 +-
 5 files changed, 248 insertions(+), 203 deletions(-)
 create mode 100644 pkgs/applications/graphics/freecad/0001-NIXOS-realthunder-don-t-ignore-PYTHONPATH.patch
 create mode 100644 pkgs/applications/graphics/freecad/generic.nix
 create mode 100644 pkgs/applications/graphics/freecad/realthunder.nix

diff --git a/pkgs/applications/graphics/freecad/0001-NIXOS-realthunder-don-t-ignore-PYTHONPATH.patch b/pkgs/applications/graphics/freecad/0001-NIXOS-realthunder-don-t-ignore-PYTHONPATH.patch
new file mode 100644
index 000000000000..8aca5ca57045
--- /dev/null
+++ b/pkgs/applications/graphics/freecad/0001-NIXOS-realthunder-don-t-ignore-PYTHONPATH.patch
@@ -0,0 +1,50 @@
+From 5c13d475c7d8d453c0a08303e664b512c92ceaee Mon Sep 17 00:00:00 2001
+From: fr33zing <fr33zing@none.none>
+Date: Mon, 11 Dec 2023 02:28:21 -0800
+Subject: [PATCH] NIXOS realthunder don't ignore PYTHONPATH
+
+---
+ src/Base/Interpreter.cpp | 4 +++-
+ src/Main/MainGui.cpp     | 3 ---
+ 2 files changed, 3 insertions(+), 4 deletions(-)
+
+diff --git a/src/Base/Interpreter.cpp b/src/Base/Interpreter.cpp
+index 4aeafc4871..689582a8cf 100644
+--- a/src/Base/Interpreter.cpp
++++ b/src/Base/Interpreter.cpp
+@@ -562,7 +562,9 @@ void initInterpreter(int argc,char *argv[])
+ {
+     PyStatus status;
+     PyConfig config;
+-    PyConfig_InitPythonConfig(&config);
++    PyConfig_InitIsolatedConfig(&config);
++    config.isolated = 0;
++    config.use_environment = 1;
+ 
+     status = PyConfig_SetBytesArgv(&config, argc, argv);
+     if (PyStatus_Exception(status)) {
+diff --git a/src/Main/MainGui.cpp b/src/Main/MainGui.cpp
+index 955740d00e..d6c4c2184d 100644
+--- a/src/Main/MainGui.cpp
++++ b/src/Main/MainGui.cpp
+@@ -123,17 +123,14 @@ int main( int argc, char ** argv )
+     // See https://forum.freecadweb.org/viewtopic.php?f=18&t=20600
+     // See Gui::Application::runApplication()
+     putenv("LC_NUMERIC=C");
+-    putenv("PYTHONPATH=");
+ #elif defined(FC_OS_MACOSX)
+     (void)QLocale::system();
+-    putenv("PYTHONPATH=");
+ #elif defined(__MINGW32__)
+     const char* mingw_prefix = getenv("MINGW_PREFIX");
+     const char* py_home = getenv("PYTHONHOME");
+     if (!py_home && mingw_prefix)
+         _putenv_s("PYTHONHOME", mingw_prefix);
+ #else
+-    _putenv("PYTHONPATH=");
+     // https://forum.freecadweb.org/viewtopic.php?f=4&t=18288
+     // https://forum.freecadweb.org/viewtopic.php?f=3&t=20515
+     const char* fc_py_home = getenv("FC_PYTHONHOME");
+-- 
+2.42.0
+
diff --git a/pkgs/applications/graphics/freecad/default.nix b/pkgs/applications/graphics/freecad/default.nix
index 1ef114c9c496..8f93ff34d0af 100644
--- a/pkgs/applications/graphics/freecad/default.nix
+++ b/pkgs/applications/graphics/freecad/default.nix
@@ -1,190 +1,8 @@
-{ lib
-, fmt
-, stdenv
-, fetchFromGitHub
-, cmake
-, doxygen
-, ninja
-, gitpython
-, boost
-, coin3d
-, eigen
-, freecad  # for passthru.tests
-, gfortran
-, gts
-, hdf5
-, libGLU
-, libXmu
-, libf2c
-, libredwg
-, libspnav
-, matplotlib
-, medfile
-, mpi
-, ode
-, opencascade-occt
-, pivy
-, pkg-config
-, ply
-, pycollada
-, pyside2
-, pyside2-tools
-, python
-, pyyaml
-, qtbase
-, qttools
-, qtwebengine
-, qtx11extras
-, qtxmlpatterns
-, runCommand  # for passthru.tests
-, scipy
-, shiboken2
-, soqt
-, spaceNavSupport ? stdenv.isLinux
-, swig
-, vtk
-, wrapQtAppsHook
-, wrapGAppsHook
-, xercesc
-, zlib
-}:
-
-stdenv.mkDerivation (finalAttrs: {
+import ./generic.nix rec {
   pname = "freecad";
   version = "0.21.2";
-
-  src = fetchFromGitHub {
-    owner = "FreeCAD";
-    repo = "FreeCAD";
-    rev = finalAttrs.version;
-    hash = "sha256-OX4s9rbGsAhH7tLJkUJYyq2A2vCdkq/73iqYo9adogs=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    ninja
-    pkg-config
-    pyside2-tools
-    gfortran
-    wrapQtAppsHook
-    wrapGAppsHook
-  ];
-
-  buildInputs = [
-    gitpython # for addon manager
-    boost
-    coin3d
-    doxygen
-    eigen
-    fmt
-    gts
-    hdf5
-    libGLU
-    libXmu
-    libf2c
-    matplotlib
-    medfile
-    mpi
-    ode
-    opencascade-occt
-    pivy
-    ply # for openSCAD file support
-    pycollada
-    pyside2
-    pyside2-tools
-    python
-    pyyaml # (at least for) PyrateWorkbench
-    qtbase
-    qttools
-    qtwebengine
-    qtxmlpatterns
-    scipy
-    shiboken2
-    soqt
-    swig
-    vtk
-    xercesc
-    zlib
-  ] ++ lib.optionals spaceNavSupport [
-    libspnav
-    qtx11extras
-  ];
-
-  patches = [
-    ./0001-NIXOS-don-t-ignore-PYTHONPATH.patch
-  ];
-
-  cmakeFlags = [
-    "-Wno-dev" # turns off warnings which otherwise makes it hard to see what is going on
-    "-DBUILD_FLAT_MESH:BOOL=ON"
-    "-DBUILD_QT5=ON"
-    "-DSHIBOKEN_INCLUDE_DIR=${shiboken2}/include"
-    "-DSHIBOKEN_LIBRARY=Shiboken2::libshiboken"
-    ("-DPYSIDE_INCLUDE_DIR=${pyside2}/include"
-      + ";${pyside2}/include/PySide2/QtCore"
-      + ";${pyside2}/include/PySide2/QtWidgets"
-      + ";${pyside2}/include/PySide2/QtGui"
-    )
-    "-DPYSIDE_LIBRARY=PySide2::pyside2"
-  ];
-
-  # This should work on both x86_64, and i686 linux
-  preBuild = ''
-    export NIX_LDFLAGS="-L${gfortran.cc}/lib64 -L${gfortran.cc}/lib $NIX_LDFLAGS";
-  '';
-
-  preConfigure = ''
-    qtWrapperArgs+=(--prefix PYTHONPATH : "$PYTHONPATH")
-  '';
-
-  qtWrapperArgs = [
-    "--set COIN_GL_NO_CURRENT_CONTEXT_CHECK 1"
-    "--prefix PATH : ${libredwg}/bin"
-    "--set QT_QPA_PLATFORM xcb"
-  ];
-
-  postFixup = ''
-    mv $out/share/doc $out
-    ln -s $out/bin/FreeCAD $out/bin/freecad
-    ln -s $out/bin/FreeCADCmd $out/bin/freecadcmd
-  '';
-
-  passthru.tests = {
-    # Check that things such as argument parsing still work correctly with
-    # the above PYTHONPATH patch. Previously the patch used above changed
-    # the `PyConfig_InitIsolatedConfig` to `PyConfig_InitPythonConfig`,
-    # which caused the built-in interpreter to attempt (and fail) to doubly
-    # parse argv. This should catch if that ever regresses and also ensures
-    # that PYTHONPATH is still respected enough for the FreeCAD console to
-    # successfully run and check that it was included in `sys.path`.
-    python-path = runCommand "freecad-test-console" {
-      nativeBuildInputs = [ freecad ];
-    } ''
-      HOME="$(mktemp -d)" PYTHONPATH="$(pwd)/test" FreeCADCmd --log-file $out -c "if not '$(pwd)/test' in sys.path: sys.exit(1)" </dev/null
-    '';
-  };
-
-  meta = {
-    homepage = "https://www.freecad.org";
-    description = "General purpose Open Source 3D CAD/MCAD/CAx/CAE/PLM modeler";
-    longDescription = ''
-      FreeCAD is an open-source parametric 3D modeler made primarily to design
-      real-life objects of any size. Parametric modeling allows you to easily
-      modify your design by going back into your model history and changing its
-      parameters.
-
-      FreeCAD allows you to sketch geometry constrained 2D shapes and use them
-      as a base to build other objects. It contains many components to adjust
-      dimensions or extract design details from 3D models to create high quality
-      production ready drawings.
-
-      FreeCAD is designed to fit a wide range of uses including product design,
-      mechanical engineering and architecture. Whether you are a hobbyist, a
-      programmer, an experienced CAD user, a student or a teacher, you will feel
-      right at home with FreeCAD.
-    '';
-    license = lib.licenses.lgpl2Plus;
-    maintainers = with lib.maintainers; [ viric gebner AndersonTorres ];
-    platforms = lib.platforms.linux;
-  };
-})
+  owner = "FreeCAD";
+  rev = version;
+  hash = "sha256-OX4s9rbGsAhH7tLJkUJYyq2A2vCdkq/73iqYo9adogs=";
+  patches = [ ./0001-NIXOS-don-t-ignore-PYTHONPATH.patch ];
+}
diff --git a/pkgs/applications/graphics/freecad/generic.nix b/pkgs/applications/graphics/freecad/generic.nix
new file mode 100644
index 000000000000..3217ada6a227
--- /dev/null
+++ b/pkgs/applications/graphics/freecad/generic.nix
@@ -0,0 +1,181 @@
+{ pname, version, owner, rev, hash, patches }:
+
+{ lib
+, fmt
+, stdenv
+, fetchFromGitHub
+, cmake
+, doxygen
+, ninja
+, coin3d
+, eigen
+, freecad # for passthru.tests
+, gfortran
+, gts
+, hdf5
+, libGLU
+, libXmu
+, libf2c
+, libredwg
+, libspnav
+, medfile
+, mpi
+, ode
+, opencascade-occt
+, pkg-config
+, python3Packages
+, qtbase
+, qttools
+, qtwebengine
+, qtx11extras
+, qtxmlpatterns
+, runCommand # for passthru.tests
+, soqt
+, spaceNavSupport ? stdenv.isLinux
+, swig
+, vtk
+, wrapQtAppsHook
+, wrapGAppsHook
+, xercesc
+, zlib
+}:
+
+let
+  inherit (python3Packages)
+    boost gitpython matplotlib pivy ply pycollada pyside2 pyside2-tools python
+    pyyaml scipy shiboken2;
+in
+stdenv.mkDerivation (finalAttrs: {
+
+  inherit pname version patches;
+
+  src = fetchFromGitHub {
+    repo = "FreeCAD";
+    inherit owner rev hash;
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+    pyside2-tools
+    gfortran
+    wrapQtAppsHook
+    wrapGAppsHook
+  ];
+
+  buildInputs = [
+    gitpython # for addon manager
+    boost
+    coin3d
+    doxygen
+    eigen
+    fmt
+    gts
+    hdf5
+    libGLU
+    libXmu
+    libf2c
+    matplotlib
+    medfile
+    mpi
+    ode
+    opencascade-occt
+    pivy
+    ply # for openSCAD file support
+    pycollada
+    pyside2
+    pyside2-tools
+    python
+    pyyaml # (at least for) PyrateWorkbench
+    qtbase
+    qttools
+    qtwebengine
+    qtxmlpatterns
+    scipy
+    shiboken2
+    soqt
+    swig
+    vtk
+    xercesc
+    zlib
+  ] ++ lib.optionals spaceNavSupport [ libspnav qtx11extras ];
+
+  cmakeFlags = [
+    "-Wno-dev" # turns off warnings which otherwise makes it hard to see what is going on
+    "-DBUILD_FLAT_MESH:BOOL=ON"
+    "-DBUILD_QT5=ON"
+    "-DSHIBOKEN_INCLUDE_DIR=${shiboken2}/include"
+    "-DSHIBOKEN_LIBRARY=Shiboken2::libshiboken"
+    ("-DPYSIDE_INCLUDE_DIR=${pyside2}/include"
+      + ";${pyside2}/include/PySide2/QtCore"
+      + ";${pyside2}/include/PySide2/QtWidgets"
+      + ";${pyside2}/include/PySide2/QtGui")
+    "-DPYSIDE_LIBRARY=PySide2::pyside2"
+  ];
+
+  # This should work on both x86_64, and i686 linux
+  preBuild = ''
+    export NIX_LDFLAGS="-L${gfortran.cc}/lib64 -L${gfortran.cc}/lib $NIX_LDFLAGS";
+  '';
+
+  preConfigure = ''
+    qtWrapperArgs+=(--prefix PYTHONPATH : "$PYTHONPATH")
+  '';
+
+  qtWrapperArgs = [
+    "--set COIN_GL_NO_CURRENT_CONTEXT_CHECK 1"
+    "--prefix PATH : ${libredwg}/bin"
+    "--set QT_QPA_PLATFORM xcb"
+  ];
+
+  postFixup = ''
+    mv $out/share/doc $out
+    ln -s $out/bin/FreeCAD $out/bin/freecad
+    ln -s $out/bin/FreeCADCmd $out/bin/freecadcmd
+  '';
+
+  passthru.tests = {
+    # Check that things such as argument parsing still work correctly with the
+    # PYTHONPATH patch. Previously the patch changed the
+    # `PyConfig_InitIsolatedConfig` to `PyConfig_InitPythonConfig`, which caused
+    # the built-in interpreter to attempt (and fail) to doubly parse argv. This
+    # should catch if that ever regresses and also ensures that PYTHONPATH is
+    # still respected enough for the FreeCAD console to successfully run and
+    # check that it was included in `sys.path`.
+    python-path = runCommand "freecad-test-console"
+      {
+        nativeBuildInputs = [ finalAttrs.finalPackage ];
+      } ''
+      HOME="$(mktemp -d)" \
+      PYTHONPATH="$(pwd)/test" \
+      FreeCADCmd --log-file $out \
+      -c "if not '$(pwd)/test' in sys.path: sys.exit(1)" </dev/null
+    '';
+  };
+
+  meta = {
+    homepage = "https://www.freecad.org";
+    description = "General purpose Open Source 3D CAD/MCAD/CAx/CAE/PLM modeler";
+    longDescription = ''
+      FreeCAD is an open-source parametric 3D modeler made primarily to design
+      real-life objects of any size. Parametric modeling allows you to easily
+      modify your design by going back into your model history and changing its
+      parameters.
+
+      FreeCAD allows you to sketch geometry constrained 2D shapes and use them
+      as a base to build other objects. It contains many components to adjust
+      dimensions or extract design details from 3D models to create high quality
+      production ready drawings.
+
+      FreeCAD is designed to fit a wide range of uses including product design,
+      mechanical engineering and architecture. Whether you are a hobbyist, a
+      programmer, an experienced CAD user, a student or a teacher, you will feel
+      right at home with FreeCAD.
+    '';
+    license = lib.licenses.lgpl2Plus;
+    maintainers = with lib.maintainers; [ viric gebner AndersonTorres ];
+    platforms = lib.platforms.linux;
+    mainProgram = "freecad";
+  };
+})
diff --git a/pkgs/applications/graphics/freecad/realthunder.nix b/pkgs/applications/graphics/freecad/realthunder.nix
new file mode 100644
index 000000000000..8354b484aab8
--- /dev/null
+++ b/pkgs/applications/graphics/freecad/realthunder.nix
@@ -0,0 +1,8 @@
+import ./generic.nix rec {
+  pname = "freecad-realthunder";
+  version = "2023.01.31";
+  owner = "realthunder";
+  rev = "${version}-edge";
+  hash = "sha256-gUziaW0HdhbNvl6rZz7n18e5f7RTHUyV8FRTkd2uzdE=";
+  patches = [ ./0001-NIXOS-realthunder-don-t-ignore-PYTHONPATH.patch ];
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c72fc1749793..e419863b9005 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32016,21 +32016,9 @@ with pkgs;
 
   fragments = callPackage ../applications/networking/p2p/fragments { };
 
-  freecad = libsForQt5.callPackage ../applications/graphics/freecad {
-    boost = python3Packages.boost;
-    inherit (python3Packages)
-      gitpython
-      matplotlib
-      pivy
-      ply
-      pycollada
-      pyside2
-      pyside2-tools
-      python
-      pyyaml
-      scipy
-      shiboken2;
-  };
+  freecad = libsForQt5.callPackage (import ../applications/graphics/freecad) {};
+
+  freecad-realthunder = libsForQt5.callPackage (import ../applications/graphics/freecad/realthunder.nix) {};
 
   freedv = callPackage ../applications/radio/freedv {
     inherit (darwin.apple_sdk.frameworks) AppKit AVFoundation Cocoa CoreMedia;
