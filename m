From: "Pavel Anpin" <pavel@anpin.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] onnxruntime-extensions: init at 0.12.0
Date: Tue, 07 May 2024 16:29:23 +0000
Message-ID: <309883.patch.53c9a56a13b1@nixpkgs.nixlore.dev>
In-Reply-To: <309883@nixpkgs.nixlore.dev>
References: <309883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309883/commits/53c9a56a13b12fd60d7fde8daf2e5c5f4b39114b
X-GitHub-Login: anpin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0001-patch-dependencies.patch             |  22 ++
 .../0002-patch-dependencies.patch             |  28 ++
 .../0003-patch-dependencies.patch             |  80 ++++++
 .../on/onnxruntime-extensions/package.nix     | 266 ++++++++++++++++++
 4 files changed, 396 insertions(+)
 create mode 100644 pkgs/by-name/on/onnxruntime-extensions/0001-patch-dependencies.patch
 create mode 100644 pkgs/by-name/on/onnxruntime-extensions/0002-patch-dependencies.patch
 create mode 100644 pkgs/by-name/on/onnxruntime-extensions/0003-patch-dependencies.patch
 create mode 100644 pkgs/by-name/on/onnxruntime-extensions/package.nix

diff --git a/pkgs/by-name/on/onnxruntime-extensions/0001-patch-dependencies.patch b/pkgs/by-name/on/onnxruntime-extensions/0001-patch-dependencies.patch
new file mode 100644
index 000000000000..6e7ced523f65
--- /dev/null
+++ b/pkgs/by-name/on/onnxruntime-extensions/0001-patch-dependencies.patch
@@ -0,0 +1,22 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 526b288..ebd1a11 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -384,8 +384,15 @@ endif()
+ # enable the opencv dependency if we have ops that require it
+ if(OCOS_ENABLE_CV2 OR OCOS_ENABLE_VISION)
+   set(_ENABLE_OPENCV ON)
+-  message(STATUS "Fetch opencv")
+-  include(opencv)
++  # message(STATUS "Fetch opencv")
++  # include(opencv)
++  find_package(OpenCV REQUIRED)
++  set(opencv_LIBS ${OpenCV_LIBS})
++  include_directories(${OpenCV_INCLUDE_DIRS})
++  if (OCOS_ENABLE_OPENCV_CODECS)
++      list(APPEND opencv_INCLUDE_DIRS ${OPENCV_MODULE_opencv_imgcodecs_LOCATION}/include)
++      list(APPEND opencv_LIBS opencv_imgcodecs)
++  endif()
+ endif()
+ 
+ if(OCOS_ENABLE_CV2)
diff --git a/pkgs/by-name/on/onnxruntime-extensions/0002-patch-dependencies.patch b/pkgs/by-name/on/onnxruntime-extensions/0002-patch-dependencies.patch
new file mode 100644
index 000000000000..e3289fdb8d60
--- /dev/null
+++ b/pkgs/by-name/on/onnxruntime-extensions/0002-patch-dependencies.patch
@@ -0,0 +1,28 @@
+diff --git a/cmake/externals/googlere2.cmake b/cmake/externals/googlere2.cmake
+index 296736d..e1e20c4 100644
+--- a/cmake/externals/googlere2.cmake
++++ b/cmake/externals/googlere2.cmake
+@@ -1,12 +1,12 @@
+-FetchContent_Declare(
+-  googlere2
+-  GIT_REPOSITORY https://github.com/google/re2.git
+-  GIT_TAG        2021-06-01
+-  EXCLUDE_FROM_ALL
+-)
++# FetchContent_Declare(
++#   googlere2
++#   GIT_REPOSITORY https://github.com/google/re2.git
++#   GIT_TAG        2021-06-01
++#   EXCLUDE_FROM_ALL
++# )
+ 
+-FetchContent_MakeAvailable(googlere2)
+-set_target_properties(re2
+-  PROPERTIES
+-      POSITION_INDEPENDENT_CODE ON
+-      FOLDER externals/google)
++# FetchContent_MakeAvailable(googlere2)
++# set_target_properties(re2
++#   PROPERTIES
++#       POSITION_INDEPENDENT_CODE ON
++#       FOLDER externals/google)
diff --git a/pkgs/by-name/on/onnxruntime-extensions/0003-patch-dependencies.patch b/pkgs/by-name/on/onnxruntime-extensions/0003-patch-dependencies.patch
new file mode 100644
index 000000000000..8f41d7d0e750
--- /dev/null
+++ b/pkgs/by-name/on/onnxruntime-extensions/0003-patch-dependencies.patch
@@ -0,0 +1,80 @@
+diff --git a/cmake/externals/sentencepieceproject.cmake b/cmake/externals/sentencepieceproject.cmake
+index dfef576..1556a47 100644
+--- a/cmake/externals/sentencepieceproject.cmake
++++ b/cmake/externals/sentencepieceproject.cmake
+@@ -1,37 +1,37 @@
+ # spm is abbreviation of sentencepiece to meet the path length limits on Windows
+-if(NOT _ONNXRUNTIME_EMBEDDED)
+-  # If extensions wasn't built in ORT, we create fetchcontent the same 3rd party library as ORT
+-  # So extensions is always consistent on the 3rd party libraries whether its build in ORT or not
++# if(NOT _ONNXRUNTIME_EMBEDDED)
++#   # If extensions wasn't built in ORT, we create fetchcontent the same 3rd party library as ORT
++#   # So extensions is always consistent on the 3rd party libraries whether its build in ORT or not
+ 
+-  # TOOD: migrate to external abseil library
+-  # include(abseil-cpp)
+-  message(STATUS "Fetch protobuf")
+-  FetchContent_Declare(
+-    protobuf
+-    GIT_REPOSITORY https://github.com/protocolbuffers/protobuf.git
+-    GIT_TAG v21.12
+-    EXCLUDE_FROM_ALL
+-    PATCH_COMMAND git checkout . && git apply --ignore-space-change --ignore-whitespace ${PROJECT_SOURCE_DIR}/cmake/externals/protobuf_cmake.patch
+-  )
++#   # TOOD: migrate to external abseil library
++#   # include(abseil-cpp)
++#   message(STATUS "Fetch protobuf")
++#   FetchContent_Declare(
++#     protobuf
++#     GIT_REPOSITORY https://github.com/protocolbuffers/protobuf.git
++#     GIT_TAG v21.12
++#     EXCLUDE_FROM_ALL
++#     PATCH_COMMAND git checkout . && git apply --ignore-space-change --ignore-whitespace ${PROJECT_SOURCE_DIR}/cmake/externals/protobuf_cmake.patch
++#   )
+   
+-  set(protobuf_BUILD_TESTS OFF CACHE BOOL "Build tests")
+-  set(protobuf_WITH_ZLIB OFF CACHE BOOL "Use zlib")
++#   set(protobuf_BUILD_TESTS OFF CACHE BOOL "Build tests")
++#   set(protobuf_WITH_ZLIB OFF CACHE BOOL "Use zlib")
+ 
+-  if(CMAKE_SYSTEM_NAME STREQUAL "Android")
+-    set(protobuf_BUILD_PROTOC_BINARIES OFF CACHE BOOL "")
+-  endif()
+-  set(protobuf_BUILD_SHARED_LIBS OFF CACHE BOOL "")
+-  if("${CMAKE_MSVC_RUNTIME_LIBRARY}" STREQUAL "" OR "${CMAKE_MSVC_RUNTIME_LIBRARY}" MATCHES "DLL$")
+-    set(protobuf_MSVC_STATIC_RUNTIME OFF CACHE BOOL "")
+-  else()
+-    set(protobuf_MSVC_STATIC_RUNTIME ON CACHE BOOL "")
+-  endif()
+-  set(protobuf_DISABLE_RTTI ON CACHE BOOL "Disable RTTI")
++#   if(CMAKE_SYSTEM_NAME STREQUAL "Android")
++#     set(protobuf_BUILD_PROTOC_BINARIES OFF CACHE BOOL "")
++#   endif()
++#   set(protobuf_BUILD_SHARED_LIBS OFF CACHE BOOL "")
++#   if("${CMAKE_MSVC_RUNTIME_LIBRARY}" STREQUAL "" OR "${CMAKE_MSVC_RUNTIME_LIBRARY}" MATCHES "DLL$")
++#     set(protobuf_MSVC_STATIC_RUNTIME OFF CACHE BOOL "")
++#   else()
++#     set(protobuf_MSVC_STATIC_RUNTIME ON CACHE BOOL "")
++#   endif()
++#   set(protobuf_DISABLE_RTTI ON CACHE BOOL "Disable RTTI")
+ 
+-  FetchContent_MakeAvailable(protobuf)
+-  set_target_properties(libprotobuf-lite PROPERTIES
+-    FOLDER externals/google)
+-endif()
++#   FetchContent_MakeAvailable(protobuf)
++#   set_target_properties(libprotobuf-lite PROPERTIES
++#     FOLDER externals/google)
++# endif()
+ 
+ # To avoid creating complicated logic to build protoc, especially for mobile platforms, we use the pre-generated pb files
+ # Uses the following command line in _deps/spm-src folder to generate the PB patch file if protobuf version is updated
+@@ -63,7 +63,7 @@ if(NOT protobuf_SOURCE_DIR)
+ endif()
+ 
+ FetchContent_MakeAvailable(spm)
+-target_link_libraries(sentencepiece-static PUBLIC protobuf::libprotobuf-lite)
++target_link_libraries(sentencepiece-static PUBLIC libprotobuf-lite)
+ set_target_properties(sentencepiece-static PROPERTIES
+   FOLDER externals/google)
+ 
diff --git a/pkgs/by-name/on/onnxruntime-extensions/package.nix b/pkgs/by-name/on/onnxruntime-extensions/package.nix
new file mode 100644
index 000000000000..77b487fc7bfe
--- /dev/null
+++ b/pkgs/by-name/on/onnxruntime-extensions/package.nix
@@ -0,0 +1,266 @@
+{ config
+, stdenv
+, lib
+, fetchFromGitHub
+# , Foundation
+, abseil-cpp
+, cmake
+, eigen
+, gtest
+, libpng
+, nlohmann_json
+, nsync
+, pkg-config
+, python3Packages
+, re2
+, zlib
+, microsoft-gsl
+, dlib
+# , iconv
+, protobuf_21
+, pythonSupport ? true
+, cudaSupport ? config.cudaSupport
+, cudaPackages ? {}
+, onnxruntime
+, buildEnv
+, simdjson
+, opencv
+, sentencepiece
+, tree
+, coreutils
+}@inputs:
+
+
+let
+  version = "0.12.0";
+
+  stdenv = throw "Use effectiveStdenv instead";
+  effectiveStdenv = if cudaSupport then cudaPackages.backendStdenv else inputs.stdenv;
+
+  cudaCapabilities = cudaPackages.cudaFlags.cudaCapabilities;
+  # E.g. [ "80" "86" "90" ]
+  cudaArchitectures = (builtins.map cudaPackages.cudaFlags.dropDot cudaCapabilities);
+  cudaArchitecturesString = lib.strings.concatStringsSep ";" cudaArchitectures;
+
+  ort = buildEnv { name = "ort"; paths = [  onnxruntime  onnxruntime.dev ]; };
+
+
+  # Provide latest dr_libs.
+  dr_libs = fetchFromGitHub {
+    owner = "mackron";
+    repo = "dr_libs";
+    rev = "dd762b861ecadf5ddd5fb03e9ca1db6707b54fbb";
+    hash = "sha256-DkE9wTwqvOkEauMqlkijvljPlpoEG5LZRKxMffkfg3c=";
+  };
+  # sentencepiece-static = fetchFromGitHub {
+  #   owner = "google";
+  #   repo = "sentencepiece";
+  #   rev = "v0.1.96";
+  #   hash = "sha256-jo8XlQJsnWpeeezDjNNhh6T473XMqe8fsApUr82Y3BU=";
+  # };
+  blingfire =  fetchFromGitHub {
+    owner = "microsoft";
+    repo = "blingfire";
+    rev = "0831265c1aca95ca02eca5bf1155e4251e545328";
+    hash = "sha256-NNS+ggDx3NYLYqyWWwP8dAtV/fTJgp4EHTJwRMgOmzQ=";
+  };
+
+  src = fetchFromGitHub {
+    owner = "microsoft";
+    repo = "onnxruntime-extensions";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-snFGnCHvHMX8IdiNzvvm8wB1LHBecUFTgDRMzVnKZxA=";
+  };
+  # sentencepiece_patched = sentencepiece.overrideAttrs(old: {
+  #   version = "v0.1.96";
+  #   src = fetchFromGitHub {
+  #     owner = "google";
+  #     repo = "sentencepiece";
+  #     rev = "refs/tags/v0.1.96";
+  #     sha256 = "sha256-jo8XlQJsnWpeeezDjNNhh6T473XMqe8fsApUr82Y3BU=";
+  #   };
+  #   patches = [
+  #     "${src}/cmake/externals/sentencepieceproject_cmake.patch"
+  #     "${src}/cmake/externals/sentencepieceproject_pb.patch"
+  #   ];
+  # });
+
+ sentencepiece_patched =
+ let patches = [
+        "${src}/cmake/externals/sentencepieceproject_cmake.patch"
+        "${src}/cmake/externals/sentencepieceproject_pb.patch"
+      ]; in
+  effectiveStdenv.mkDerivation {
+      inherit patches;
+      pname = "sentencepiece_patched";
+      version = "v0.1.96";
+      src = fetchFromGitHub {
+        owner = "google";
+        repo = "sentencepiece";
+        rev = "refs/tags/v0.1.96";
+        sha256 = "sha256-jo8XlQJsnWpeeezDjNNhh6T473XMqe8fsApUr82Y3BU=";
+      };
+      # Disable build and install phases
+      # buildPhase = "true";
+      dontConfigure = true;
+      dontBuild = true;
+      installPhase = ''
+        mkdir -p $out
+        cp -r * $out
+      '';
+    };
+
+in
+effectiveStdenv.mkDerivation rec {
+  pname = "onnxruntime-extensions";
+  inherit version src;
+
+
+  patches = [
+    ./0001-patch-dependencies.patch
+    ./0002-patch-dependencies.patch
+    ./0003-patch-dependencies.patch
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    python3Packages.python
+    protobuf_21
+    ort
+    simdjson
+  ] ++ lib.optionals pythonSupport (with python3Packages; [
+    pip
+    python
+    # pythonOutputDistHook
+    # setuptools
+    # wheel
+    # python3Packages.onnxruntime
+  ]) ++ lib.optionals cudaSupport [
+    cudaPackages.cuda_nvcc
+  ];
+
+  buildInputs = [
+    eigen
+    libpng
+    zlib
+    nlohmann_json
+    microsoft-gsl
+    ort
+    dlib
+    opencv
+    # opencv.cxxdev
+    abseil-cpp
+    protobuf_21
+    re2
+    # sentencepiece_patched
+
+
+  ] ++ lib.optionals pythonSupport (with python3Packages; [
+    numpy
+    pybind11
+    packaging
+  ])
+  # ++ lib.optionals effectiveStdenv.isDarwin [
+  #   Foundation
+  #   iconv
+  # ]
+   ++ lib.optionals cudaSupport (with cudaPackages; [
+    cuda_cccl # cub/cub.cuh
+    libcublas # cublas_v2.h
+    libcurand # curand.h
+    libcusparse # cusparse.h
+    libcufft # cufft.h
+    cudnn # cudnn.h
+    cuda_cudart
+  ]);
+
+  nativeCheckInputs = [
+    gtest
+  ] ++ lib.optionals pythonSupport (with python3Packages; [
+    pytest
+    sympy
+    onnx
+  ]);
+
+  # Python's wheel is stored in a separate dist output
+  outputs = [ "out" "dev"] ;
+
+  enableParallelBuilding = true;
+
+  cmakeDir = "cmake";
+
+  cmakeFlags = [
+    "-S .."
+    "-DFETCHCONTENT_FULLY_DISCONNECTED=ON"
+    "-DFETCHCONTENT_QUIET=OFF"
+    "-DCMAKE_POSITION_INDEPENDENT_CODE=ON"
+    "-DOCOS_ENABLE_STATIC_LIB=ON"
+    "-DOCOS_ENABLE_C_API=ON"
+    "-DOCOS_BUILD_PRESET=ort_genai"
+    "-DOCOS_BUILD_PYTHON=${if pythonSupport then "ON" else "OFF"}"
+    "-DONNXRUNTIME_PKG_DIR=${ort}"
+    "-DOCOS_ONNXRUNTIME_VERSION=${onnxruntime.version}"
+    "-DCMAKE_PREFIX_PATH=${protobuf_21}/lib/cmake"
+    "-DFETCHCONTENT_SOURCE_DIR_GSL=${microsoft-gsl.src}"
+    "-DFETCHCONTENT_SOURCE_DIR_DR_LIBS=${dr_libs}"
+    "-DFETCHCONTENT_SOURCE_DIR_DLIB=${dlib.src}"
+  ]
+  ++ lib.optionals cudaSupport [
+    "-DOCOS_USE_CUDA=ON"
+    (lib.cmakeFeature "onnxruntime_CUDNN_HOME" "${cudaPackages.cudnn}")
+    (lib.cmakeFeature "CMAKE_CUDA_ARCHITECTURES" cudaArchitecturesString)
+    (lib.cmakeFeature "onnxruntime_NVCC_THREADS" "1")
+    "-DCUDA_HOME=${cudaPackages.cuda_nvcc}"
+    (lib.cmakeFeature "CMAKE_CUDA_COMPILER" "${cudaPackages.cuda_nvcc}/bin/nvcc")
+
+  ];
+
+  env = lib.optionalAttrs effectiveStdenv.cc.isClang {
+    NIX_CFLAGS_COMPILE = toString [
+      "-Wno-error=deprecated-declarations"
+      "-Wno-error=unused-but-set-variable"
+    ];
+  };
+
+  doCheck = !cudaSupport;
+
+  requiredSystemFeatures = lib.optionals cudaSupport [ "big-parallel" ];
+
+  postInstall = ''
+    cp lib/libortcustomops.a $out/lib/
+    cp lib/libocos_operators.a $out/lib/
+    cp lib/libnoexcep_operators.a $out/lib/
+    cp lib/libextensions_pydll.so $out/lib/
+
+    ln -s $out/lib/libortextensions.so  $out/lib/libonnxruntime_extensions.so
+
+    cp -r $src/include $out/
+    chmod +w $out/include
+    cp $src/shared/api/*.h $out/include/
+    cp $src/shared/api/*.hpp $out/include/
+    cp $src/base/*.h $out/include/
+  '';
+
+  passthru = {
+    inherit cudaSupport cudaPackages onnxruntime; # for the python module
+    protobuf = protobuf_21;
+    # tests = lib.optionalAttrs pythonSupport {
+    #   python = python3Packages.onnxruntime-genai;
+    # };
+  };
+
+  meta = with lib; {
+    description = "A specialized pre- and post- processing library for ONNX Runtime ";
+    longDescription = ''
+      ONNXRuntime-Extensions is a C/C++ library that extends the capability of the ONNX models and inference with ONNX Runtime, via ONNX Runtime Custom Operator ABIs.
+      It includes a set of ONNX Runtime Custom Operator to support the common pre- and post-processing operators for vision, text, and nlp models.
+    '';
+    homepage = "https://github.com/microsoft/onnxruntime-extensions";
+    changelog = "https://github.com/microsoft/onnxruntime-extensions/releases/tag/v${version}";
+    # https://github.com/microsoft/onnxruntime/blob/master/BUILD.md#architectures
+    platforms = platforms.unix;
+    license = licenses.mit;
+    maintainers = with maintainers; [ anpin ];
+  };
+}
