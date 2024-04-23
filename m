From: "Connor Baker" <connorbaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/71] caffe: remove
Date: Tue, 23 Apr 2024 03:54:20 +0000
Message-ID: <306172.patch.de425e34a97d@nixpkgs.nixlore.dev>
In-Reply-To: <306172@nixpkgs.nixlore.dev>
References: <306172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306172/commits/de425e34a97dfcdba5a10cfa8500cc980a855dcc
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Caffe is unmaintained in and out of Nixpkgs.
---
 .../science/math/caffe/darwin.patch           |  47 -----
 .../science/math/caffe/default.nix            | 162 ------------------
 .../science/math/caffe/python.patch           |  70 --------
 pkgs/top-level/all-packages.nix               |  10 --
 pkgs/top-level/python-packages.nix            |  10 --
 pkgs/top-level/release-alternatives.nix       |   2 +-
 pkgs/top-level/release-cuda.nix               |   1 -
 7 files changed, 1 insertion(+), 301 deletions(-)
 delete mode 100644 pkgs/applications/science/math/caffe/darwin.patch
 delete mode 100644 pkgs/applications/science/math/caffe/default.nix
 delete mode 100644 pkgs/applications/science/math/caffe/python.patch

diff --git a/pkgs/applications/science/math/caffe/darwin.patch b/pkgs/applications/science/math/caffe/darwin.patch
deleted file mode 100644
index e8fa6a683f73..000000000000
--- a/pkgs/applications/science/math/caffe/darwin.patch
+++ /dev/null
@@ -1,47 +0,0 @@
-diff --git a/Makefile b/Makefile
-index c823f66e..65b90c5e 100644
---- a/Makefile
-+++ b/Makefile
-@@ -32,9 +32,9 @@ SRC_DIRS := $(shell find * -type d -exec bash -c "find {} -maxdepth 1 \
- LIBRARY_NAME := $(PROJECT)
- LIB_BUILD_DIR := $(BUILD_DIR)/lib
- STATIC_NAME := $(LIB_BUILD_DIR)/lib$(LIBRARY_NAME).a
--DYNAMIC_VERSION_MAJOR 		:= 1
--DYNAMIC_VERSION_MINOR 		:= 0
--DYNAMIC_VERSION_REVISION 	:= 0
-+DYNAMIC_VERSION_MAJOR		:= 1
-+DYNAMIC_VERSION_MINOR		:= 0
-+DYNAMIC_VERSION_REVISION	:= 0
- DYNAMIC_NAME_SHORT := lib$(LIBRARY_NAME).so
- #DYNAMIC_SONAME_SHORT := $(DYNAMIC_NAME_SHORT).$(DYNAMIC_VERSION_MAJOR)
- DYNAMIC_VERSIONED_NAME_SHORT := $(DYNAMIC_NAME_SHORT).$(DYNAMIC_VERSION_MAJOR).$(DYNAMIC_VERSION_MINOR).$(DYNAMIC_VERSION_REVISION)
-diff --git a/cmake/Dependencies.cmake b/cmake/Dependencies.cmake
-index c48255c8..cf4c580e 100644
---- a/cmake/Dependencies.cmake
-+++ b/cmake/Dependencies.cmake
-@@ -105,7 +105,6 @@ if(USE_OPENCV)
- endif()
- 
- # ---[ BLAS
--if(NOT APPLE)
-   set(BLAS "Atlas" CACHE STRING "Selected BLAS library")
-   set_property(CACHE BLAS PROPERTY STRINGS "Atlas;Open;MKL")
- 
-@@ -123,17 +122,6 @@ if(NOT APPLE)
-     list(APPEND Caffe_LINKER_LIBS PUBLIC ${MKL_LIBRARIES})
-     list(APPEND Caffe_DEFINITIONS PUBLIC -DUSE_MKL)
-   endif()
--elseif(APPLE)
--  find_package(vecLib REQUIRED)
--  list(APPEND Caffe_INCLUDE_DIRS PUBLIC ${vecLib_INCLUDE_DIR})
--  list(APPEND Caffe_LINKER_LIBS PUBLIC ${vecLib_LINKER_LIBS})
--
--  if(VECLIB_FOUND)
--    if(NOT vecLib_INCLUDE_DIR MATCHES "^/System/Library/Frameworks/vecLib.framework.*")
--      list(APPEND Caffe_DEFINITIONS PUBLIC -DUSE_ACCELERATE)
--    endif()
--  endif()
--endif()
- 
- # ---[ Python
- if(BUILD_python)
diff --git a/pkgs/applications/science/math/caffe/default.nix b/pkgs/applications/science/math/caffe/default.nix
deleted file mode 100644
index 0f36c4783df7..000000000000
--- a/pkgs/applications/science/math/caffe/default.nix
+++ /dev/null
@@ -1,162 +0,0 @@
-{ config, stdenv, lib
-, fetchFromGitHub
-, fetchurl
-, fetchpatch
-, cmake
-, boost
-, gflags
-, glog
-, hdf5-cpp
-, opencv4
-, protobuf
-, doxygen
-, blas
-, Accelerate, CoreGraphics, CoreVideo
-, lmdbSupport ? true, lmdb
-, leveldbSupport ? true, leveldb, snappy
-, cudaSupport ? config.cudaSupport, cudaPackages ? { }
-, cudnnSupport ? cudaSupport
-, ncclSupport ? false
-, pythonSupport ? false, python ? null, numpy ? null
-, substituteAll
-}:
-
-let
-  inherit (cudaPackages) backendStdenv cudatoolkit nccl;
-  # The default for cudatoolkit 10.1 is CUDNN 8.0.5, the last version to support CUDA 10.1.
-  # However, this caffe does not build with CUDNN 8.x, so we use CUDNN 7.6.5 instead.
-  # Earlier versions of cudatoolkit use pre-8.x CUDNN, so we use the default.
-  hasCudnn =
-    if lib.versionOlder cudatoolkit.version "10.1"
-    then cudaPackages ? cudnn
-    else cudaPackages ? cudnn_7_6;
-
-  toggle = bool: if bool then "ON" else "OFF";
-
-  test_model_weights = fetchurl {
-    url = "http://dl.caffe.berkeleyvision.org/bvlc_reference_caffenet.caffemodel";
-    sha256 = "472d4a06035497b180636d8a82667129960371375bd10fcb6df5c6c7631f25e0";
-  };
-in
-
-stdenv.mkDerivation rec {
-  pname = "caffe";
-  version = "1.0";
-
-  src = fetchFromGitHub {
-    owner = "BVLC";
-    repo = "caffe";
-    rev = version;
-    sha256 = "104jp3cm823i3cdph7hgsnj6l77ygbwsy35mdmzhmsi4jxprd9j3";
-  };
-
-  nativeBuildInputs = [ cmake doxygen ];
-
-  cmakeFlags =
-    # It's important that caffe is passed the major and minor version only because that's what
-    # boost_python expects
-    [ (if pythonSupport then "-Dpython_version=${python.pythonVersion}" else "-DBUILD_python=OFF")
-      "-DBLAS=open"
-    ] ++ (if cudaSupport then [
-           "-DCUDA_ARCH_NAME=All"
-           "-DCUDA_HOST_COMPILER=${backendStdenv.cc}/bin/cc"
-         ] else [ "-DCPU_ONLY=ON" ])
-      ++ ["-DUSE_NCCL=${toggle ncclSupport}"]
-      ++ ["-DUSE_LEVELDB=${toggle leveldbSupport}"]
-      ++ ["-DUSE_LMDB=${toggle lmdbSupport}"];
-
-  buildInputs = [ boost gflags glog protobuf hdf5-cpp opencv4 blas ]
-                ++ lib.optional cudaSupport cudatoolkit
-                ++ lib.optional (lib.versionOlder cudatoolkit.version "10.1" && hasCudnn) cudaPackages.cudnn
-                ++ lib.optional (lib.versionAtLeast cudatoolkit.version "10.1" && hasCudnn) cudaPackages.cudnn_7_6
-                ++ lib.optional lmdbSupport lmdb
-                ++ lib.optional ncclSupport nccl
-                ++ lib.optionals leveldbSupport [ leveldb snappy ]
-                ++ lib.optionals pythonSupport [ python numpy ]
-                ++ lib.optionals stdenv.isDarwin [ Accelerate CoreGraphics CoreVideo ]
-                ;
-
-  propagatedBuildInputs = lib.optionals pythonSupport (
-    # requirements.txt
-    let pp = python.pkgs; in ([
-      pp.numpy pp.scipy pp.scikit-image pp.h5py
-      pp.matplotlib pp.ipython pp.networkx pp.nose
-      pp.pandas pp.python-dateutil pp.protobuf pp.gflags
-      pp.pyyaml pp.pillow pp.six
-    ] ++ lib.optional leveldbSupport pp.leveldb)
-  );
-
-  outputs = [ "bin" "out" ];
-  propagatedBuildOutputs = []; # otherwise propagates out -> bin cycle
-
-  patches = [
-    ./darwin.patch
-    (fetchpatch {
-       name = "support-opencv4";
-       url = "https://github.com/BVLC/caffe/pull/6638/commits/0a04cc2ccd37ba36843c18fea2d5cbae6e7dd2b5.patch";
-       hash = "sha256-ZegTvp0tTHlopQv+UzHDigs6XLkP2VfqLCWXl6aKJSI=";
-     })
-  ] ++ lib.optional pythonSupport (substituteAll {
-    src = ./python.patch;
-    inherit (python.sourceVersion) major minor;  # Should be changed in case of PyPy
-  });
-
-  postPatch = ''
-    substituteInPlace src/caffe/util/io.cpp --replace \
-      'SetTotalBytesLimit(kProtoReadBytesLimit, 536870912)' \
-      'SetTotalBytesLimit(kProtoReadBytesLimit)'
-  '' + lib.optionalString (cudaSupport && lib.versionAtLeast cudatoolkit.version "9.0") ''
-    # CUDA 9.0 doesn't support sm_20
-    sed -i 's,20 21(20) ,,' cmake/Cuda.cmake
-  '';
-
-  preConfigure = lib.optionalString pythonSupport ''
-    # We need this when building with Python bindings
-    export BOOST_LIBRARYDIR="${boost.out}/lib";
-  '';
-
-  postInstall = ''
-    # Internal static library.
-    rm $out/lib/libproto.a
-
-    # Install models
-    cp -a ../models $out/share/Caffe/models
-
-    moveToOutput "bin" "$bin"
-  '' + lib.optionalString pythonSupport ''
-    mkdir -p $out/${python.sitePackages}
-    mv $out/python/caffe $out/${python.sitePackages}
-    rm -rf $out/python
-  '';
-
-  doInstallCheck = false; # build takes more than 30 min otherwise
-  installCheckPhase = ''
-    model=bvlc_reference_caffenet
-    m_path="$out/share/Caffe/models/$model"
-    $bin/bin/caffe test \
-      -model "$m_path/deploy.prototxt" \
-      -solver "$m_path/solver.prototxt" \
-      -weights "${test_model_weights}"
-  '';
-
-  meta = with lib; {
-    description = "Deep learning framework";
-    longDescription = ''
-      Caffe is a deep learning framework made with expression, speed, and
-      modularity in mind. It is developed by the Berkeley Vision and Learning
-      Center (BVLC) and by community contributors.
-    '';
-    homepage = "http://caffe.berkeleyvision.org/";
-    maintainers = [ ];
-    broken =
-      (pythonSupport && (python.isPy310))
-      || cudaSupport
-      || !(leveldbSupport -> (leveldb != null && snappy != null))
-      || !(cudnnSupport -> (hasCudnn && cudaSupport))
-      || !(ncclSupport -> (cudaSupport && !nccl.meta.unsupported))
-      || !(pythonSupport -> (python != null && numpy != null))
-    ;
-    license = licenses.bsd2;
-    platforms = platforms.linux ++ platforms.darwin;
-  };
-}
diff --git a/pkgs/applications/science/math/caffe/python.patch b/pkgs/applications/science/math/caffe/python.patch
deleted file mode 100644
index dac5071aa08c..000000000000
--- a/pkgs/applications/science/math/caffe/python.patch
+++ /dev/null
@@ -1,70 +0,0 @@
-commit b14ca23651d390fcae4a929dedc7c33a83453a66
-Author: Frederik Rietdijk <fridh@fridh.nl>
-Date:   Sun Feb 17 08:41:27 2019 +0100
-
-    Find boost_pythonXX
-
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 08f56a33..0a04592a 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -99,10 +99,10 @@ add_subdirectory(docs)
- add_custom_target(lint COMMAND ${CMAKE_COMMAND} -P ${PROJECT_SOURCE_DIR}/cmake/lint.cmake)
- 
- # ---[ pytest target
--if(BUILD_python)
--  add_custom_target(pytest COMMAND python${python_version} -m unittest discover -s caffe/test WORKING_DIRECTORY ${PROJECT_SOURCE_DIR}/python )
--  add_dependencies(pytest pycaffe)
--endif()
-+# if(BUILD_python)
-+#   add_custom_target(pytest COMMAND python${python_version} -m unittest discover -s caffe/test WORKING_DIRECTORY ${PROJECT_SOURCE_DIR}/python )
-+#   add_dependencies(pytest pycaffe)
-+# endif()
- 
- # ---[ uninstall target
- configure_file(
-diff --git a/cmake/Dependencies.cmake b/cmake/Dependencies.cmake
-index 4a5bac47..be026d43 100644
---- a/cmake/Dependencies.cmake
-+++ b/cmake/Dependencies.cmake
-@@ -141,37 +141,14 @@ if(BUILD_python)
-     # use python3
-     find_package(PythonInterp 3.0)
-     find_package(PythonLibs 3.0)
--    find_package(NumPy 1.7.1)
--    # Find the matching boost python implementation
--    set(version ${PYTHONLIBS_VERSION_STRING})
--
--    STRING( REGEX REPLACE "[^0-9]" "" boost_py_version ${version} )
--    find_package(Boost 1.46 COMPONENTS "python-py${boost_py_version}")
--    set(Boost_PYTHON_FOUND ${Boost_PYTHON-PY${boost_py_version}_FOUND})
--
--    while(NOT "${version}" STREQUAL "" AND NOT Boost_PYTHON_FOUND)
--      STRING( REGEX REPLACE "([0-9.]+).[0-9]+" "\\1" version ${version} )
--
--      STRING( REGEX REPLACE "[^0-9]" "" boost_py_version ${version} )
--      find_package(Boost 1.46 COMPONENTS "python-py${boost_py_version}")
--      set(Boost_PYTHON_FOUND ${Boost_PYTHON-PY${boost_py_version}_FOUND})
--
--      STRING( REGEX MATCHALL "([0-9.]+).[0-9]+" has_more_version ${version} )
--      if("${has_more_version}" STREQUAL "")
--        break()
--      endif()
--    endwhile()
--    if(NOT Boost_PYTHON_FOUND)
--      find_package(Boost 1.46 COMPONENTS python)
--    endif()
-   else()
-     # disable Python 3 search
-     find_package(PythonInterp 2.7)
-     find_package(PythonLibs 2.7)
--    find_package(NumPy 1.7.1)
--    find_package(Boost 1.46 COMPONENTS python)
-   endif()
--  if(PYTHONLIBS_FOUND AND NUMPY_FOUND AND Boost_PYTHON_FOUND)
-+  find_package(NumPy 1.7.1)
-+  find_package(Boost 1.46 REQUIRED COMPONENTS python@major@@minor@)
-+  if(PYTHONLIBS_FOUND AND NUMPY_FOUND AND Boost_PYTHON@major@@minor@_FOUND)
-     set(HAVE_PYTHON TRUE)
-     if(BUILD_python_layer)
-       list(APPEND Caffe_DEFINITIONS PRIVATE -DWITH_PYTHON_LAYER)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6e3447c17dfa..99813af1f319 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -37516,16 +37516,6 @@ with pkgs;
 
   ### SCIENCE / MATH
 
-  caffe = callPackage ../applications/science/math/caffe ({
-    inherit (config) cudaSupport;
-    cudaPackages = cudaPackages_10_1;
-    opencv4 = opencv4WithoutCuda; # Used only for image loading.
-    blas = openblas;
-    inherit (darwin.apple_sdk.frameworks) Accelerate CoreGraphics CoreVideo;
-  } // (config.caffe or {}));
-
-  caffeWithCuda = caffe.override { cudaSupport = true; };
-
   caffeine-ng = callPackage ../tools/X11/caffeine-ng { };
 
   dap = callPackage ../applications/science/math/dap { };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fb1c6cdddf59..bd6f6e29e05b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1947,16 +1947,6 @@ self: super: with self; {
 
   cachy = callPackage ../development/python-modules/cachy { };
 
-  caffe = toPythonModule (pkgs.caffe.override {
-    pythonSupport = true;
-    inherit (self) python numpy boost;
-  });
-
-  caffeWithCuda = toPythonModule (pkgs.caffeWithCuda.override {
-    pythonSupport = true;
-    inherit (self) python numpy boost;
-  });
-
   caio = callPackage ../development/python-modules/caio { };
 
   cairocffi = callPackage ../development/python-modules/cairocffi { };
diff --git a/pkgs/top-level/release-alternatives.nix b/pkgs/top-level/release-alternatives.nix
index 788f052eda52..292d084b3c0c 100644
--- a/pkgs/top-level/release-alternatives.nix
+++ b/pkgs/top-level/release-alternatives.nix
@@ -17,7 +17,7 @@ let
     "lammps" "lammps-mpi"
 
     # requires openblas
-    # "caffe" "mxnet" "flint" "sage" "sageWithDoc"
+    # "mxnet" "flint" "sage" "sageWithDoc"
 
     # broken
     # "gnss-sdr" "octave-jit" "openmodelica" "torch"
diff --git a/pkgs/top-level/release-cuda.nix b/pkgs/top-level/release-cuda.nix
index f655114737e9..945f0e6d2954 100644
--- a/pkgs/top-level/release-cuda.nix
+++ b/pkgs/top-level/release-cuda.nix
@@ -118,7 +118,6 @@ let
       python3Packages = {
         boxx = linux;
         bpycv = linux;
-        caffe = linux;
         catboost = linux;
         chainer = linux;
         cupy = linux;
