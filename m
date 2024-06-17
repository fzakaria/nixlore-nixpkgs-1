From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] fixup! nerfstudio: init at 1.1.2
Date: Mon, 17 Jun 2024 19:20:34 +0000
Message-ID: <320599.patch.ead454f48452@nixpkgs.nixlore.dev>
In-Reply-To: <320599@nixpkgs.nixlore.dev>
References: <320599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320599/commits/ead454f48452b2ef11ac5f7bc4679d1bda602cdb
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/one-dpl/package.nix           |  31 +++
 pkgs/by-name/op/open3d/Findfilament.cmake     |   3 +-
 pkgs/by-name/op/open3d/package.nix            | 184 +++++++++++++-----
 pkgs/by-name/po/poisson-recon/package.nix     |  31 +++
 .../python-modules/nerfacc/default.nix        |   4 +-
 pkgs/top-level/all-packages.nix               |   1 +
 6 files changed, 204 insertions(+), 50 deletions(-)
 create mode 100644 pkgs/by-name/on/one-dpl/package.nix

diff --git a/pkgs/by-name/on/one-dpl/package.nix b/pkgs/by-name/on/one-dpl/package.nix
new file mode 100644
index 000000000000..87d70a72faab
--- /dev/null
+++ b/pkgs/by-name/on/one-dpl/package.nix
@@ -0,0 +1,31 @@
+{
+    lib,
+    stdenv,
+    fetchFromGitHub,
+    cmake,
+    tbbLatest,
+  }:
+
+  stdenv.mkDerivation rec {
+    pname = "one-dpl";
+    version = "2022.5.0-rc1";
+
+    src = fetchFromGitHub {
+      owner = "oneapi-src";
+      repo = "oneDPL";
+      rev = "oneDPL-${version}";
+      hash = "sha256-deaCe2Ih8bG6HeTIbPDCD0qd/Gi7frjRifrB8rwulAw=";
+    };
+
+    nativeBuildInputs = [ cmake ];
+    buildInputs = [ tbbLatest ];
+
+    meta = {
+      description = "OneAPI DPC++ Library (oneDPL) https://software.intel.com/content/www/us/en/develop/tools/oneapi/components/dpc-library.html";
+      homepage = "https://github.com/oneapi-src/oneDPL";
+      license = lib.licenses.asl20;
+      maintainers = with lib.maintainers; [ SomeoneSerge ];
+      mainProgram = "one-dpl";
+      platforms = lib.platforms.all;
+    };
+  }
diff --git a/pkgs/by-name/op/open3d/Findfilament.cmake b/pkgs/by-name/op/open3d/Findfilament.cmake
index eb1e98cd4ff6..9379da0b2fab 100644
--- a/pkgs/by-name/op/open3d/Findfilament.cmake
+++ b/pkgs/by-name/op/open3d/Findfilament.cmake
@@ -34,7 +34,8 @@ find_path(
 find_program(
   FILAMENT_MATC
   NAMES matc
-  HINTS ${filament_DIR})
+  HINTS ${filament_DIR}
+  PATH_SUFFIXES bin)
 
 include(FindPackageHandleStandardArgs)
 find_package_handle_standard_args(
diff --git a/pkgs/by-name/op/open3d/package.nix b/pkgs/by-name/op/open3d/package.nix
index 4f495edd20fa..651647bd752e 100644
--- a/pkgs/by-name/op/open3d/package.nix
+++ b/pkgs/by-name/op/open3d/package.nix
@@ -16,31 +16,45 @@
   fmt,
   glew,
   glfw3,
+  minizip,
   imgui,
   ispc,
   jsoncpp,
+  lapack,
   libjpeg,
   libjpeg_turbo,
   liblzf,
   libpng,
   libz,
+  mesa,
+  mkl,
   msgpack,
   nanoflann,
   nasm,
+  one-dpl,
+  openblas,
   pkg-config,
   poisson-recon,
   qhull,
   stdgpu,
-  tbb,
+  tbbLatest,
   tinyobjloader,
   vtk,
   vulkan-headers,
   vulkan-loader,
+  withMkl ? blas.provider.pname == "mkl",
   withPython ? false,
   xorg,
   zeromq,
+  open3DRendering ? "gui",
 }:
 
+assert builtins.elem open3DRendering [
+  "headless"
+  "gui"
+  null
+];
+
 let
   buildPkg = p: p.__spliced.buildHost or p;
 in
@@ -48,6 +62,11 @@ in
 stdenv.mkDerivation rec {
   pname = "open3d";
   version = "0.18.0";
+  outputs = [
+    "bin"
+    "out"
+    "dev"
+  ];
 
   src = fetchFromGitHub {
     owner = "isl-org";
@@ -66,6 +85,13 @@ stdenv.mkDerivation rec {
     find_package(msgpack REQUIRED GLOBAL)
     find_package(TinyGLTF REQUIRED GLOBAL)
     add_library(TinyGLTF::TinyGLTF ALIAS tinygltf::tinygltf)
+
+    set(POISSON_INCLUDE_DIRS "${lib.getDev poisson-recon}/include")
+
+    find_package(oneDPL REQUIRED GLOBAL)
+    add_library(3rdparty_onedpl ALIAS oneDPL)
+    add_library(ext_parallelstl ALIAS oneDPL)
+    set(PARALLELSTL_INCLUDE_DIRS "${lib.getDev one-dpl}/include/")
   '';
   passAsFile = [ "extraFindPackages" ];
 
@@ -81,11 +107,22 @@ stdenv.mkDerivation rec {
     substituteInPlace 3rdparty/find_dependencies.cmake \
       --replace-fail \
         'include(''${Open3D_3RDPARTY_DIR}/uvatlas/uvatlas.cmake)' \
-        '# include(''${Open3D_3RDPARTY_DIR}/uvatlas/uvatlas.cmake)'
+        '# include(''${Open3D_3RDPARTY_DIR}/uvatlas/uvatlas.cmake)' \
+      --replace-fail \
+        "GLEW::GLEW" \
+        "GLEW::glew" \
+      --replace-fail \
+        "PACKAGE GLEW" \
+        "PACKAGE glew" \
+      --replace-fail \
+        "/usr/bin/matc" \
+        "${lib.getExe' filament "matc"}"
 
     sed -i "1r $extraFindPackagesPath" 3rdparty/find_dependencies.cmake
 
     rm -rf build/filament
+    echo "" > 3rdparty/possionrecon/possionrecon.cmake
+    echo "" > 3rdparty/parallelstl/parallelstl.cmake
 
     echo "Installing extraCmakeFindModules" >&2
     mkdir -p cmake/
@@ -98,6 +135,11 @@ stdenv.mkDerivation rec {
     addToSearchPath CMAKE_MODULE_PATH "$PWD/cmake"
   '';
 
+  NIX_CFLAGS_COMPILE = [
+    # Remove noise
+    "-Wno-int-to-pointer-cast"
+  ];
+
   cmakeBuildDir = "builddir"; # build/ is checked in git
 
   nativeBuildInputs = [
@@ -107,64 +149,112 @@ stdenv.mkDerivation rec {
     pkg-config
   ];
 
-  buildInputs = [
-    assimp
-    blas
-    boringssl
-    curl
-    draco.tinygltf
-    eigen
-    embree
-    filament
-    fmt
-    glew
-    glfw3
-    imgui
-    jsoncpp
-    libjpeg
-    libjpeg_turbo
-    liblzf
-    libpng
-    libz
-    msgpack
-    nanoflann
-    poisson-recon
-    qhull
-    tbb
-    tinyobjloader
-    vtk
-    vulkan-headers
-    vulkan-loader
-    xorg.libX11
-    xorg.libXcursor
-    xorg.libXinerama
-    xorg.libXrandr
-    zeromq
-  ] ++ lib.optionals cudaSupport [ stdgpu ];
+  buildInputs =
+    [
+      assimp
+      blas
+      boringssl
+      curl
+      draco.tinygltf
+      eigen
+      embree
+      filament
+      fmt
+      glew
+      glfw3
+      imgui
+      jsoncpp
+      lapack
+      libjpeg
+      libjpeg_turbo
+      liblzf
+      libpng
+      libz
+      msgpack
+      nanoflann
+      one-dpl
+      poisson-recon
+      qhull
+      tbbLatest
+      tinyobjloader
+      vtk
+      vulkan-headers
+      vulkan-loader
+      xorg.libX11
+      xorg.libXcursor
+      xorg.libXinerama
+      xorg.libXrandr
+      minizip # unzip.h
+      zeromq
+    ]
+    ++ lib.optionals (open3DRendering == "headless") [
+      mesa
+      mesa.osmesa
+    ]
+    ++ lib.optionals cudaSupport [ stdgpu ]
+    ++ lib.optionals withMkl [
+      # Currently, the blas/lapack shims do not expose original package info
+      # (e.g. the original cmake configs)
+      mkl
+    ]
+    ++ lib.optionals (!withMkl) [ openblas ];
 
   preConfigure = ''
     # Set all of the USE_SYSTEM_* variables
     while IFS= read name ; do
+      if [[ "$cmakeFlags" == *"$name":BOOL* ]] ; then
+        continue
+      fi
       cmakeFlags+=" -D''${name}:BOOL=ON"
     done < <(grep '\bUSE_SYSTEM[_a-zA-Z0-9]\+\b' --only-matching CMakeLists.txt)
     export cmakeFlags
   '';
 
-  cmakeFlags = [
-    (lib.cmakeBool "BUILD_PYTHON_MODULE" withPython)
-    (lib.cmakeBool "FETCHCONTENT_FULLY_DISCONNECTED" true)
-    (lib.cmakeFeature "FETCHCONTENT_TRY_FIND_PACKAGE_MODE" "ALWAYS")
-    (lib.cmakeFeature "CMAKE_ISPC_COMPILER" (lib.getExe (buildPkg ispc)))
-    (lib.cmakeFeature "BORINGSSL_ROOT_DIR" "${lib.getDev boringssl}")
+  cmakeFlags =
+    [
+      (lib.cmakeBool "BUILD_PYTHON_MODULE" withPython)
+      (lib.cmakeBool "FETCHCONTENT_FULLY_DISCONNECTED" true)
+      (lib.cmakeFeature "FETCHCONTENT_TRY_FIND_PACKAGE_MODE" "ALWAYS")
+      (lib.cmakeBool "DEVELOPER_BUILD" false)
 
-    # Doesn't seem to generate a `*Config.cmake` file
-    (lib.cmakeFeature "filament_DIR" "${lib.getDev filament}/share/cmake")
+      # `USE_BLAS && USE_SYSTEM_BLAS` means `find_package(BLAS)`;
+      # `!USE_BLAS && USE_SYSTEM_BLAS` means "download MKL from anaconda";
+      # `USE_BLAS && !USE_SYSTEM_BLAS` means "build a vendored copy of openblas".
+      (lib.cmakeBool "USE_SYSTEM_BLAS" true)
+      (lib.cmakeBool "USE_BLAS" (!withMkl)) # "Use BLAS/LAPACK instead of MKL"
 
-    # Should work without this but it doesn't
-    (lib.cmakeFeature "TinyGLTF_DIR" "${lib.getDev draco.tinygltf}/lib/cmake")
-  ];
+      # TBD; these fetch additional vendored dependencies
+      (lib.cmakeBool "WITH_IPPICV" false) # "Intel Performance Primitives"
+      (lib.cmakeBool "BUILD_WEBRTC" false) # A "WebRTC visualizer"
+      (lib.cmakeBool "BUILD_VTK_FROM_SOURCE" false)
+      (lib.cmakeBool "OPEN3D_USE_ONEAPI_PACKAGES" withMkl)
+      (lib.cmakeBool "BUILD_SYCL_MODULE" false) # "Build SYCL module with Intel oneAPI"
+      (lib.cmakeBool "PREFER_OSX_HOMEBREW" false)
+      (lib.cmakeFeature "POISSON_INCLUDE_DIRS" "${lib.getDev poisson-recon}/include")
+
+      (lib.cmakeFeature "CMAKE_ISPC_COMPILER" (lib.getExe (buildPkg ispc)))
+      (lib.cmakeFeature "BORINGSSL_ROOT_DIR" "${lib.getDev boringssl}")
+
+      # Doesn't seem to generate a `*Config.cmake` file
+      (lib.cmakeFeature "filament_DIR" "${lib.getDev filament}/share/cmake")
+      (lib.cmakeFeature "FILAMENT_PRECOMPILED_ROOT" "${lib.getLib filament}")
+
+      # Should work without this but it doesn't
+      (lib.cmakeFeature "TinyGLTF_DIR" "${lib.getDev draco.tinygltf}/lib/cmake")
+
+      (lib.cmakeBool "BUILD_GUI" (open3DRendering == "gui"))
+      (lib.cmakeBool "ENABLE_HEADLESS_RENDERING" (open3DRendering == "headless"))
+    ]
+    ++ lib.optionals (open3DRendering == "headless") [
+      (lib.cmakeFeature "OSMESA_INCLUDE_DIR" "${lib.getDev mesa}/include")
+      (lib.cmakeFeature "OSMESA_ROOT" "${lib.getDev mesa}")
+      # (lib.cmakeFeature "OSMESA_ROOT" "${lib.getOutput "osmesa" mesa}")
+      # Somehow, open3d overrides OSMESA_INCLUDE_DIR if it locates OSMESA_LIBRARY via OSMESA_ROOT
+      (lib.cmakeFeature "OSMESA_LIBRARY" "${lib.getOutput "osmesa" mesa}/lib/libOSMesa${stdenv.hostPlatform.extensions.sharedLibrary}")
+    ];
 
   meta = {
+    broken = withMkl || cudaSupport;
     description = "Open3D: A Modern Library for 3D Data Processing";
     homepage = "https://github.com/isl-org/Open3D/";
     changelog = "https://github.com/isl-org/Open3D/blob/${src.rev}/CHANGELOG.md";
diff --git a/pkgs/by-name/po/poisson-recon/package.nix b/pkgs/by-name/po/poisson-recon/package.nix
index b2c604974bcf..ebe4fa3f54b2 100644
--- a/pkgs/by-name/po/poisson-recon/package.nix
+++ b/pkgs/by-name/po/poisson-recon/package.nix
@@ -38,6 +38,37 @@ stdenv.mkDerivation rec {
     export NIX_CFLAGS_COMPILE
   '';
 
+  # E.g. Open3D uses "#include "PoissonRecon/Src/PointStreamData.h"
+  includePrefix = "PoissonRecon";
+
+  installPhase = ''
+    runHook preInstall
+
+    while IFS= read -r -d $'\0' path ; do
+      if [[ ! -d "''${!outputLib}/lib" ]] ; then
+        mkdir -p "''${!outputLib}/lib"
+      fi
+      cp "$path" "''${!outputLib}/lib"/
+    done < <( find \( -iname '*.so' -o -iname '*.a' \) -print0 )
+
+    while IFS= read -r -d $'\0' relPath ; do
+      local dirName="''${includePrefix}/$(dirname "$relPath")"
+      if [[ ! -d "''${!outputInclude}/include/$dirName" ]] ; then
+        mkdir -p "''${!outputInclude}/include/$dirName"
+      fi
+      cp "$relPath" "''${!outputInclude}/include/$includePrefix/$relPath"
+    done < <( find \( -iname '*.h' -o -iname '*.inl' \) -print0 )
+
+    while IFS= read -r -d $'\0' relPath ; do
+      if [[ ! -d "''${!outputBin}/bin" ]] ; then
+        mkdir -p "''${!outputBin}/bin"
+      fi
+      cp "$relPath" "''${!outputBin}/bin"
+    done < <( find \( -executable -a -type f \) -print0 )
+
+    runHook postInstall
+  '';
+
   meta = {
     description = "Poisson Surface Reconstruction";
     homepage = "https://github.com/isl-org/Open3D-PoissonRecon";
diff --git a/pkgs/development/python-modules/nerfacc/default.nix b/pkgs/development/python-modules/nerfacc/default.nix
index 70cb65daf45b..66df05083451 100644
--- a/pkgs/development/python-modules/nerfacc/default.nix
+++ b/pkgs/development/python-modules/nerfacc/default.nix
@@ -12,13 +12,13 @@
   config,
   cudaSupport ? config.cudaSupport,
   cudaPackages,
-}:
+}@inputs:
 
 buildPythonPackage rec {
   pname = "nerfacc";
   version = "0.5.3";
   pyproject = true;
-  stdenv = if cudaSupport then cudaPackages.backendStdenv else stdenv;
+  stdenv = if cudaSupport then cudaPackages.backendStdenv else inputs.stdenv;
 
   src = fetchFromGitHub {
     owner = "nerfstudio-project";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3168d602e1b9..4d19213a7caa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16888,6 +16888,7 @@ with pkgs;
   tbb_2021_11 = callPackage ../development/libraries/tbb { };
   # many packages still fail with latest version
   tbb = tbb_2020_3;
+  tbbLatest = tbb_2021_11;
 
   terra = callPackage ../development/compilers/terra {
     inherit (darwin) libobjc;
