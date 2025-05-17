From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] vtk: 9.2.6 -> 9.4.2
Date: Sat, 17 May 2025 12:10:13 +0000
Message-ID: <407910.patch.20659ca16c01@nixpkgs.nixlore.dev>
In-Reply-To: <407910@nixpkgs.nixlore.dev>
References: <407910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407910/commits/20659ca16c01386aaf19d043d24a5c620b3f64a6
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/vtk/default.nix  | 396 +++++++++++++++-----
 pkgs/development/libraries/vtk/vtk.egg-info |   5 -
 pkgs/top-level/aliases.nix                  |   1 +
 pkgs/top-level/all-packages.nix             |  12 +-
 pkgs/top-level/python-packages.nix          |   4 +-
 5 files changed, 301 insertions(+), 117 deletions(-)
 delete mode 100644 pkgs/development/libraries/vtk/vtk.egg-info

diff --git a/pkgs/development/libraries/vtk/default.nix b/pkgs/development/libraries/vtk/default.nix
index d20e59c756a0..153f300dc986 100644
--- a/pkgs/development/libraries/vtk/default.nix
+++ b/pkgs/development/libraries/vtk/default.nix
@@ -1,142 +1,330 @@
 {
-  stdenv,
   lib,
+  newScope,
+  stdenv,
   fetchurl,
+  fetchpatch2,
   cmake,
-  libGLU,
-  libGL,
-  libX11,
-  xorgproto,
-  libXt,
+  mpi,
+  fmt,
+  verdict,
+  double-conversion,
+  python3Packages,
+
+  # headers used by vtk and downstream packages
+  boost,
+  cli11,
+  eigen,
+  exprtk,
+  utf8cpp,
+  nlohmann_json,
+
+  # common data libraries
+  lz4,
+  xz,
+  zlib,
+  pugixml,
+  expat,
+  jsoncpp,
+  libxml2,
+
+  # io modules
+  ffmpeg,
+  libjpeg,
   libpng,
   libtiff,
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
+  proj,
+  sqlite,
+  libogg,
+  libharu,
+  libtheora,
+  hdf5,
+  netcdf,
+  opencascade-occt,
 
-let
-  inherit (lib) optionalString optionals;
+  # threading
+  tbb,
 
-  version = "9.2.6";
-  pythonMajor = lib.substring 0 1 python.pythonVersion;
+  # rendering
+  freetype,
+  fontconfig,
+  libX11,
+  libXfixes,
+  libXrender,
+  libXcursor,
+  gl2ps,
+  libGL,
+  qt5,
+  qt6,
 
-in
-stdenv.mkDerivation {
-  pname = "vtk" + optionalString enableEgl "-egl" + optionalString enableQt "-qvtk";
-  inherit version;
+  # check
+  ctestCheckHook,
+  headlessDisplayHook,
+  mpiCheckPhaseHook,
 
-  src = fetchurl {
-    url = "https://www.vtk.org/files/release/9.2/VTK-9.2.6.tar.gz";
-    sha256 = "sha256-BvyNScTlb0mMQPyzilY+2NTsMTWNAQHomI8LtNU53RI=";
-  };
+  # custom options
+  withQt5 ? false,
+  withQt6 ? false,
+  mpiSupport ? false,
+  enablePython ? false,
+}:
+let
+  vtkPackages = lib.makeScope newScope (self: {
+    inherit
+      mpi
+      mpiSupport
+      ;
 
-  nativeBuildInputs = [ cmake ];
+    hdf5 = hdf5.override {
+      inherit mpi mpiSupport;
+      cppSupport = !mpiSupport;
+    };
+    netcdf = self.callPackage netcdf.override { };
+  });
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "vtk";
+  version = "9.4.2";
 
-  buildInputs =
+  srcs =
     [
-      libpng
-      libtiff
+      (fetchurl {
+        url = "https://www.vtk.org/files/release/${lib.versions.majorMinor finalAttrs.version}/VTK-${finalAttrs.version}.tar.gz";
+        hash = "sha256-NsmODalrsSow/lNwgJeqlJLntm1cOzZuHI3CUeKFagI=";
+      })
     ]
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
+    ++ lib.optionals finalAttrs.finalPackage.doCheck [
+      (fetchurl {
+        url = "https://www.vtk.org/files/release/${lib.versions.majorMinor finalAttrs.version}/VTKData-${finalAttrs.version}.tar.gz";
+        hash = "sha256-Hgqj32POOXXSnutmmF/DczMIJPkMKZG+UpUa0qgkGxE=";
+      })
     ];
-  propagatedBuildInputs = optionals stdenv.hostPlatform.isLinux [
-    libX11
-    libGL
-  ];
-  # see https://github.com/NixOS/nixpkgs/pull/178367#issuecomment-1238827254
 
-  patches = map fetchpatch patchesToFetch;
+  patches = [
+    (fetchpatch2 {
+      url = "https://gitlab.archlinux.org/archlinux/packaging/packages/vtk/-/raw/b4d07bd7ee5917e2c32f7f056cf78472bcf1cec2/netcdf-4.9.3.patch?full_index=1";
+      hash = "sha256-h1NVeLuwAj7eUG/WSvrpXN9PtpjFQ/lzXmJncwY0r7w=";
+    })
+  ];
 
-  # GCC 13: error: 'int64_t' in namespace 'std' does not name a type
   postPatch =
     ''
-      sed '1i#include <cstdint>' \
-        -i ThirdParty/libproj/vtklibproj/src/proj_json_streaming_writer.hpp \
-        -i IO/Image/vtkSEPReader.h
+      substituteInPlace Filters/Sources/Testing/Cxx/TestHyperTreeGridSourceDistributed.cxx \
+        --replace-fail "<char, NbTrees>" "<signed char, NbTrees>"
     ''
-    + optionalString stdenv.hostPlatform.isDarwin ''
-      sed -i 's|COMMAND vtkHashSource|COMMAND "DYLD_LIBRARY_PATH=''${VTK_BINARY_DIR}/lib" ''${VTK_BINARY_DIR}/bin/vtkHashSource-${majorVersion}|' ./Parallel/Core/CMakeLists.txt
-      sed -i 's/fprintf(output, shift)/fprintf(output, "%s", shift)/' ./ThirdParty/libxml2/vtklibxml2/xmlschemas.c
-      sed -i 's/fprintf(output, shift)/fprintf(output, "%s", shift)/g' ./ThirdParty/libxml2/vtklibxml2/xpath.c
+    # While char_traits<uint8_t> is not officially supported by any C++
+    # standard, gcc and libcxx(<19) have extensions to support the type. The
+    # C++20 standard introduces support for char_traits<char8_t>.
+    # Starting with libcxx-19, the extensions to support char_traits<T> where
+    # T is not a type specified by a C++ standard has been dropped. See
+    # https://reviews.llvm.org/D138307 for details.
+    + lib.optionalString stdenv.cc.isClang ''
+      substituteInPlace IO/Geometry/vtkGLTFDocumentLoaderInternals.cxx \
+        --replace-fail "return value == extensionUsedByModel;" "return value == extensionUsedByModel.get<std::string>();" \
+        --replace-fail "return value == extensionRequiredByModel;" "return value == extensionRequiredByModel.get<std::string>();"
+
+      echo "vtk_module_set_properties(VTK::ParallelDIY CXX_STANDARD 20)" >> Parallel/DIY/CMakeLists.txt
+      echo "vtk_module_set_properties(VTK::FiltersExtraction CXX_STANDARD 20)" >> Filters/Extraction/CMakeLists.txt
     '';
 
-  dontWrapQtApps = true;
+  nativeBuildInputs = [ cmake ] ++ lib.optional enablePython python3Packages.python;
 
-  # Shared libraries don't work, because of rpath troubles with the current
-  # nixpkgs cmake approach. It wants to call a binary at build time, just
-  # built and requiring one of the shared objects.
-  # At least, we use -fPIC for other packages to be able to use this in shared
-  # objects.
-  cmakeFlags =
+  buildInputs = [
+    ffmpeg
+    opencascade-occt
+  ];
+
+  # propagated by VTK-vtk-module-find-packages.cmake
+  propagatedBuildInputs =
     [
-      "-DCMAKE_C_FLAGS=-fPIC"
-      "-DCMAKE_CXX_FLAGS=-fPIC"
-      "-DVTK_MODULE_USE_EXTERNAL_vtkpng=ON"
-      "-DVTK_MODULE_USE_EXTERNAL_vtktiff=1"
-      "-DVTK_MODULE_ENABLE_VTK_RenderingExternal=YES"
+      fmt
+      boost
+      verdict
+      double-conversion
+
+      # headers used by vtk and downstream packages
+      cli11
+      eigen
+      exprtk
+      utf8cpp
+      nlohmann_json
+
+      # common data libraries
+      lz4
+      xz
+      zlib
+      pugixml
+      expat
+      jsoncpp
+      libxml2
+
+      # io modules
+      libjpeg
+      libpng
+      libtiff
+      proj
+      sqlite
+      libogg
+      libharu
+      libtheora
+      vtkPackages.hdf5
+      vtkPackages.netcdf
+
+      # rendering
+      freetype
+      fontconfig
     ]
-    ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
-      "-DOPENGL_INCLUDE_DIR=${lib.getInclude libGL}/include"
-      (lib.cmakeBool "VTK_OPENGL_HAS_EGL" enableEgl)
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      libX11
+      libXfixes
+      libXrender
+      libXcursor
+      gl2ps
+      libGL
+      tbb
     ]
-    ++ [
-      "-DCMAKE_INSTALL_LIBDIR=lib"
-      "-DCMAKE_INSTALL_INCLUDEDIR=include"
-      "-DCMAKE_INSTALL_BINDIR=bin"
-      "-DVTK_VERSIONED_INSTALL=OFF"
+    ++ lib.optionals mpiSupport [
+      mpi
     ]
-    ++ optionals enableQt [
-      "-DVTK_GROUP_ENABLE_Qt:STRING=YES"
+    ++ lib.optionals withQt5 [
+      qt5.qttools
+      qt5.qtdeclarative
     ]
-    ++ optionals enablePython [
-      "-DVTK_WRAP_PYTHON:BOOL=ON"
-      "-DVTK_PYTHON_VERSION:STRING=${pythonMajor}"
+    ++ lib.optionals withQt6 [
+      qt6.qttools
+      qt6.qtdeclarative
+    ]
+    # create meta package providing dist-info for python3Pacakges.vtk that common cmake build does not do
+    ++ lib.optionals enablePython [
+      (python3Packages.mkPythonMetaPackage {
+        inherit (finalAttrs) pname version meta;
+        dependencies =
+          with python3Packages;
+          [
+            wslink
+            numpy
+            matplotlib
+          ]
+          ++ lib.optional mpiSupport (mpi4py.override { inherit mpi; });
+      })
     ];
 
-  env = {
-    # Lots of warnings in vendored code…
-    NIX_CFLAGS_COMPILE =
-      if stdenv.cc.isClang then
-        "-Wno-error=incompatible-function-pointer-types"
-      else
-        "-Wno-error=incompatible-pointer-types";
-  };
+  # wrapper script calls qmlplugindump, crashes due to lack of minimal platform plugin
+  # Could not find the Qt platform plugin "minimal" in ""
+  preConfigure = lib.optionalString withQt5 ''
+    export QT_PLUGIN_PATH=${lib.getBin qt5.qtbase}/${qt5.qtbase.qtPluginPrefix}
+  '';
+
+  cmakeFlags =
+    [
+      (lib.cmakeBool "VTK_VERSIONED_INSTALL" false)
+      (lib.cmakeBool "VTK_USE_MPI" mpiSupport)
+      (lib.cmakeBool "VTK_USE_EXTERNAL" true)
+      (lib.cmakeBool "VTK_MODULE_USE_EXTERNAL_VTK_fast_float" false) # required version incompatible
+      (lib.cmakeBool "VTK_MODULE_USE_EXTERNAL_VTK_pegtl" false) # required version incompatible
+      (lib.cmakeBool "VTK_MODULE_USE_EXTERNAL_VTK_cgns" false) # missing in nixpkgs
+      (lib.cmakeBool "VTK_MODULE_USE_EXTERNAL_VTK_ioss" false) # missing in nixpkgs
+      (lib.cmakeBool "VTK_MODULE_USE_EXTERNAL_VTK_token" false) # missing in nixpkgs
+      (lib.cmakeBool "VTK_MODULE_USE_EXTERNAL_VTK_xdmf2" false) # missing in nixpkgs
+      (lib.cmakeBool "VTK_MODULE_USE_EXTERNAL_VTK_xdmf3" false) # missing in nixpkgs
+      (lib.cmakeBool "VTK_MODULE_USE_EXTERNAL_VTK_gl2ps" stdenv.hostPlatform.isLinux) # External gl2ps causes failure linking to macOS OpenGL.framework
+      (lib.cmakeFeature "VTK_MODULE_ENABLE_VTK_IOOCCT" "YES")
+      (lib.cmakeFeature "VTK_MODULE_ENABLE_VTK_IOFFMPEG" "YES")
+      (lib.cmakeFeature "VTK_MODULE_ENABLE_VTK_IOXdmf2" "YES")
+      (lib.cmakeFeature "VTK_MODULE_ENABLE_VTK_IOXdmf3" "YES")
+      (lib.cmakeFeature "CMAKE_INSTALL_BINDIR" "bin")
+      (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
+      (lib.cmakeFeature "CMAKE_INSTALL_INCLUDEDIR" "include")
+      # `VTK_SMP_IMPLEMENTATION_TYPE` can be used to select one of Sequential, OpenMP, TBB, and STDThread.
+      (lib.cmakeFeature "VTK_SMP_IMPLEMENTATION_TYPE" (
+        if stdenv.hostPlatform.isLinux then "TBB" else "STDThread"
+      ))
+    ]
+    ++ lib.optionals (withQt6 || withQt5) [
+      (lib.cmakeFeature "VTK_GROUP_ENABLE_Qt" "YES")
+      (lib.cmakeFeature "VTK_QT_VERSION" "Auto") # will search for Qt6 first
+    ]
+    ++ lib.optionals enablePython [
+      (lib.cmakeBool "VTK_WRAP_PYTHON" true)
+      (lib.cmakeBool "VTK_BUILD_PYI_FILES" true)
+      (lib.cmakeFeature "VTK_PYTHON_VERSION" "3")
+      (lib.cmakeFeature "VTK_MODULE_ENABLE_VTK_WebPython" "YES")
+    ]
+    ++ lib.optionals finalAttrs.finalPackage.doCheck [
+      (lib.cmakeFeature "VTK_BUILD_TESTING" "ON")
+    ];
 
-  postInstall = optionalString enablePython ''
-    substitute \
-      ${./vtk.egg-info} \
-      $out/${python.sitePackages}/vtk-${version}.egg-info \
-      --subst-var-by VTK_VER "${version}"
+  preCheck =
+    lib.optionalString withQt5 ''
+      export QML2_IMPORT_PATH=${lib.getBin qt5.qtdeclarative}/${qt5.qtbase.qtQmlPrefix}
+    ''
+    + lib.optionalString withQt6 ''
+      export QML2_IMPORT_PATH=${lib.getBin qt6.qtdeclarative}/${qt6.qtbase.qtQmlPrefix}
+    ''
+    # libvtkglad.so will find and load libGL.so at runtime.
+    + lib.optionalString stdenv.hostPlatform.isLinux ''
+      patchelf --add-rpath ${lib.getLib libGL}/lib lib/libvtkglad${stdenv.hostPlatform.extensions.sharedLibrary}
+    '';
+
+  __darwinAllowLocalNetworking = finalAttrs.finalPackage.doCheck && mpiSupport;
+
+  nativeCheckInputs = [
+    ctestCheckHook
+    headlessDisplayHook
+  ] ++ lib.optional mpiSupport mpiCheckPhaseHook;
+
+  # Test results may vary across platforms; we primarily support x86_64-linux
+  doCheck = stdenv.hostPlatform.isx86_64 && stdenv.hostPlatform.isLinux;
+
+  disabledTests = [
+    # flaky tests
+    "VTK::GUISupportQtQuickCxx-TestQQuickVTKRenderItem"
+    "VTK::GUISupportQtQuickCxx-TestQQuickVTKRenderItemWidget"
+    "VTK::GUISupportQtQuickCxx-TestQQuickVTKRenderWindow"
+    "VTK::InteractionWidgetsPython-TestTensorWidget2"
+    "VTK::RenderingOpenGL2Cxx-TestGlyph3DMapperPickability"
+    # caught SIGSEGV/SIGTERM in mpiexec
+    "VTK::FiltersParallelCxx-MPI-DistributedData"
+    "VTK::FiltersParallelCxx-MPI-DistributedDataRenderPass"
+    # caught SIGSEGV in _XFlush(libX11.so)
+    "VTK::RenderingCoreCxx-TestCompositePolyDataMapperToggleScalarVisibilities"
+    "VTK::CommonDataModelCxx-quadraticIntersection"
+  ];
+
+  # byte-compile python modules since the CMake build does not do it
+  postInstall = lib.optionalString enablePython ''
+    python -m compileall -s $out $out/${python3Packages.python.sitePackages}
   '';
 
-  meta = with lib; {
+  dontWrapQtApps = true;
+
+  postFixup =
+    # Remove thirdparty find module that have been provided in nixpkgs
+    ''
+      rm -rf $out/lib/cmake/vtk/patches
+      rm $out/lib/cmake/vtk/Find{double-conversion,EXPAT,Freetype,utf8cpp,LibXml2,FontConfig}.cmake
+    ''
+    # add rpath again as the rpath will be stripped in fixupPhase.
+    + lib.optionalString stdenv.hostPlatform.isLinux ''
+      patchelf --add-rpath ${lib.getLib libGL}/lib $out/lib/libvtkglad${stdenv.hostPlatform.extensions.sharedLibrary}
+    '';
+
+  passthru = {
+    inherit
+      enablePython
+      mpiSupport
+      vtkPackages
+      ;
+  };
+
+  meta = {
     description = "Open source libraries for 3D computer graphics, image processing and visualization";
     homepage = "https://www.vtk.org/";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [
       tfmoraes
+      qbisi
     ];
-    platforms = platforms.unix;
-    badPlatforms = optionals enableEgl platforms.darwin;
+    platforms = lib.platforms.unix;
   };
-}
+})
diff --git a/pkgs/development/libraries/vtk/vtk.egg-info b/pkgs/development/libraries/vtk/vtk.egg-info
deleted file mode 100644
index c932fce54070..000000000000
--- a/pkgs/development/libraries/vtk/vtk.egg-info
+++ /dev/null
@@ -1,5 +0,0 @@
-Metadata-Version: 2.1
-Name: vtk
-Version: @VTK_VER@
-Summary: VTK is an open-source toolkit for 3D computer graphics, image processing, and visualization
-Platform: UNKNOWN
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index a6cf0e2bdd4d..ec8465b68c25 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2001,6 +2001,7 @@ mapAliases {
   vocal = throw "'vocal' has been archived upstream. Consider using 'gnome-podcasts' or 'kasts' instead."; # Added 2025-04-12
   void = throw "'void' has been removed due to lack of upstream maintenance"; # Added 2025-01-25
   volnoti = throw "'volnoti' has been removed due to lack of maintenance upstream."; # Added 2024-12-04
+  vtk_9_egl = lib.warnOnInstantiate "vtk_9 is built with EGL enabled now, use vtk_9 instead" vtk_9; # Added 2025-05-22
   vuze = throw "'vuze' was removed because it is unmaintained upstream and insecure (CVE-2018-13417). BiglyBT is a maintained fork."; # Added 2024-11-22
   vwm = throw "'vwm' was removed as it is broken and not maintained upstream"; # Added 2025-05-17
   inherit (libsForQt5.mauiPackages) vvave; # added 2022-05-17
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8efa62cef509..23e658d76e18 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9740,18 +9740,18 @@ with pkgs;
     wine = wineWowPackages.staging;
   };
 
-  vtk_9 = libsForQt5.callPackage ../development/libraries/vtk {
-    stdenv = if stdenv.cc.isClang then llvmPackages_17.stdenv else stdenv;
-  };
+  vtk_9 = libsForQt5.callPackage ../development/libraries/vtk { };
 
-  vtk_9_withQt5 = vtk_9.override { enableQt = true; };
+  vtk_9_withQt5 = vtk_9.override { withQt5 = true; };
 
-  vtk = vtk_9;
+  vtk_9_withQt6 = vtk_9.override { withQt6 = true; };
 
-  vtk_9_egl = vtk_9.override { enableEgl = true; };
+  vtk = vtk_9;
 
   vtkWithQt5 = vtk_9_withQt5;
 
+  vtkWithQt6 = vtk_9_withQt6;
+
   vulkan-caps-viewer = libsForQt5.callPackage ../tools/graphics/vulkan-caps-viewer { };
 
   wayland = callPackage ../development/libraries/wayland { };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 40184e7e11e3..0c108925611c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18824,8 +18824,8 @@ self: super: with self; {
   vtjp = callPackage ../development/python-modules/vtjp { };
 
   vtk = toPythonModule (
-    pkgs.vtk_9.override {
-      inherit python;
+    pkgs.vtk.override {
+      python3Packages = self;
       enablePython = true;
     }
   );
