From: "Pavel Anpin" <pavel@anpin.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] onnxruntime-genai: init at 0.2.0-rc4
Date: Tue, 07 May 2024 16:29:22 +0000
Message-ID: <309883.patch.f341f6f8452f@nixpkgs.nixlore.dev>
In-Reply-To: <309883@nixpkgs.nixlore.dev>
References: <309883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309883/commits/f341f6f8452fe64f3c0bb94bb9977dae0af63ffd
X-GitHub-Login: anpin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0001-dont-copy-files-into-wheel.patch     |  19 ++
 pkgs/by-name/on/onnxruntime-genai/package.nix | 208 ++++++++++++++++++
 .../onnxruntime-genai/default.nix             |  75 +++++++
 pkgs/top-level/all-packages.nix               |   4 +
 pkgs/top-level/python-packages.nix            |   7 +
 5 files changed, 313 insertions(+)
 create mode 100644 pkgs/by-name/on/onnxruntime-genai/0001-dont-copy-files-into-wheel.patch
 create mode 100644 pkgs/by-name/on/onnxruntime-genai/package.nix
 create mode 100644 pkgs/development/python-modules/onnxruntime-genai/default.nix

diff --git a/pkgs/by-name/on/onnxruntime-genai/0001-dont-copy-files-into-wheel.patch b/pkgs/by-name/on/onnxruntime-genai/0001-dont-copy-files-into-wheel.patch
new file mode 100644
index 000000000000..8734733d86e9
--- /dev/null
+++ b/pkgs/by-name/on/onnxruntime-genai/0001-dont-copy-files-into-wheel.patch
@@ -0,0 +1,19 @@
+diff --git a/src/python/CMakeLists.txt b/src/python/CMakeLists.txt
+index bc85d8b..b76f7f4 100644
+--- a/src/python/CMakeLists.txt
++++ b/src/python/CMakeLists.txt
+@@ -44,14 +44,6 @@ if(BUILD_WHEEL)
+ 
+   # Copy over any additional python files
+   file(COPY "${CMAKE_CURRENT_SOURCE_DIR}/py/" DESTINATION ${WHEEL_TARGET_NAME}/)
+-  file(COPY "${CMAKE_SOURCE_DIR}/ThirdPartyNotices.txt" DESTINATION ${WHEEL_TARGET_NAME}/)
+-
+-  add_custom_command(TARGET python POST_BUILD
+-    COMMAND ${CMAKE_COMMAND} -E copy
+-    ${onnxruntime_libs} $<TARGET_FILE:python>
+-    ${WHEEL_TARGET_NAME}
+-    COMMENT "Copying files to wheel directory: ${WHEEL_TARGET_NAME}"
+-  )
+   set(auditwheel_exclude_list
+     "libcublas.so.11"
+     "libcublas.so.12"
diff --git a/pkgs/by-name/on/onnxruntime-genai/package.nix b/pkgs/by-name/on/onnxruntime-genai/package.nix
new file mode 100644
index 000000000000..1437fb94d70d
--- /dev/null
+++ b/pkgs/by-name/on/onnxruntime-genai/package.nix
@@ -0,0 +1,208 @@
+{ config
+, stdenv
+, lib
+, fetchFromGitHub
+, Foundation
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
+, iconv
+, protobuf_21
+, pythonSupport ? true
+, cudaSupport ? config.cudaSupport
+, cudaPackages ? {}
+, onnxruntime
+, buildEnv
+, simdjson
+}@inputs:
+
+
+let
+  version = "0.2.0-rc4";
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
+in
+effectiveStdenv.mkDerivation rec {
+  pname = "onnxruntime-genai";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "microsoft";
+    repo = "onnxruntime-genai";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-BTVJSa4ltcy9sURQ/Q2ou9h3bLphh01va9bogoobxAs=";
+  };
+
+  patches = [
+    # If you stumble on these patches trying to update onnxruntime, check
+    # `git blame` and ping the introducers.
+
+    # Context: we want the upstream to
+    # - during nix build target directory doesn't have write permissions, so we do these actions in postBuild phase
+    ./0001-dont-copy-files-into-wheel.patch
+  ] ++ lib.optionals cudaSupport [
+    # This patch is copied from onnxruntime main package
+    # We apply the referenced 1064.patch ourselves to our nix dependency.
+    #  FIND_PACKAGE_ARGS for CUDA was added in https://github.com/microsoft/onnxruntime/commit/87744e5 so it might be possible to delete this patch after upgrading to 1.17.0
+    # ./nvcc-gsl.patch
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
+    pythonOutputDistHook
+    setuptools
+    wheel
+    python3Packages.onnxruntime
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
+  ] ++ lib.optionals pythonSupport (with python3Packages; [
+    numpy
+    pybind11
+    packaging
+  ]) ++ lib.optionals effectiveStdenv.isDarwin [
+    Foundation
+    iconv
+  ] ++ lib.optionals cudaSupport (with cudaPackages; [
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
+  outputs = [ "out" ] ++ lib.optionals pythonSupport [ "dist" ];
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
+    "-DBUILD_WHEEL=${if pythonSupport then "ON" else "OFF"}"
+    "-DUSE_DML=OFF"
+    "-DORT_HOME=${ort}"
+    (lib.cmakeBool "USE_CUDA" cudaSupport)
+    "-DFETCHCONTENT_SOURCE_DIR_SIMDJSON=${simdjson.src}"
+    "-DFETCHCONTENT_SOURCE_DIR_GSL=${microsoft-gsl.src}"
+    "-DFETCHCONTENT_SOURCE_DIR_GOOGLETEST=${gtest.src}"
+  ]
+  ++ lib.optionals cudaSupport [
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
+  postPatch = lib.optionalString (!cudaSupport) ''
+    substituteInPlace cmake/options.cmake \
+      --replace-fail  'option(USE_CUDA "Build with CUDA support" ON)' 'option(USE_CUDA "Build with CUDA support" OFF)'
+  '' + lib.optionalString (!pythonSupport) ''
+    substituteInPlace cmake/options.cmake \
+      --replace-fail  'option(ENABLE_PYTHON "Build the Python API." ON)' 'option(ENABLE_PYTHON "Build the Python API." OFF)'
+  '';
+
+  postBuild = lib.optionalString pythonSupport ''
+    cd wheel
+    chmod +w onnxruntime_genai
+    cp ../src/python/onnxruntime_genai.cpython-311-x86_64-linux-gnu.so onnxruntime_genai/
+    cp $src/ThirdPartyNotices.txt onnxruntime_genai/
+    ${python3Packages.python.interpreter} setup.py bdist_wheel
+    cd ..
+  '';
+
+  postInstall = ''
+    pwd
+    mkdir -p $out/lib
+    cp libonnxruntime-genai.so $out/lib/
+    mkdir -p dist
+    cp -r wheel/dist/. dist/
+  '';
+
+  passthru = {
+    inherit cudaSupport cudaPackages onnxruntime; # for the python module
+    protobuf = protobuf_21;
+    tests = lib.optionalAttrs pythonSupport {
+      python = python3Packages.onnxruntime-genai;
+    };
+  };
+
+  meta = with lib; {
+    description = "Cross-platform, high performance scoring engine for ML models";
+    longDescription = ''
+      ONNX Runtime is a performance-focused complete scoring engine
+      for Open Neural Network Exchange (ONNX) models, with an open
+      extensible architecture to continually address the latest developments
+      in AI and Deep Learning. ONNX Runtime stays up to date with the ONNX
+      standard with complete implementation of all ONNX operators, and
+      supports all ONNX releases (1.2+) with both future and backwards
+      compatibility.
+    '';
+    homepage = "https://github.com/microsoft/onnxruntime-genai";
+    changelog = "https://github.com/microsoft/onnxruntime-genai/releases/tag/v${version}";
+    # https://github.com/microsoft/onnxruntime/blob/master/BUILD.md#architectures
+    platforms = platforms.unix;
+    license = licenses.mit;
+    maintainers = with maintainers; [ anpin ];
+  };
+}
diff --git a/pkgs/development/python-modules/onnxruntime-genai/default.nix b/pkgs/development/python-modules/onnxruntime-genai/default.nix
new file mode 100644
index 000000000000..e971dc7909eb
--- /dev/null
+++ b/pkgs/development/python-modules/onnxruntime-genai/default.nix
@@ -0,0 +1,75 @@
+{ lib
+, stdenv
+, buildPythonPackage
+, autoPatchelfHook
+, pythonRelaxDepsHook
+, onnxruntime-genai
+, coloredlogs
+, numpy
+, packaging
+, oneDNN
+, re2
+
+}:
+
+# onnxruntime requires an older protobuf.
+# Doing an override in protobuf in the python-packages set
+# can give you a functioning Python package but note not
+# all Python packages will be compatible then.
+#
+# Because protobuf is not always needed we remove it
+# as a runtime dependency from our wheel.
+#
+# We do include here the non-Python protobuf so the shared libs
+# link correctly. If you do also want to include the Python
+# protobuf, you can add it to your Python env, but be aware
+# the version likely mismatches with what is used here.
+
+buildPythonPackage {
+  inherit (onnxruntime-genai) pname version;
+  format = "wheel";
+  src = onnxruntime-genai.dist;
+
+  unpackPhase = ''
+    cp -r $src dist
+    chmod +w dist
+  '';
+
+  nativeBuildInputs = [
+    pythonRelaxDepsHook
+  ] ++ lib.optionals stdenv.isLinux [
+    autoPatchelfHook
+  ];
+
+  # This project requires fairly large dependencies such as sympy which we really don't always need.
+  pythonRemoveDeps = [
+    "flatbuffers"
+    "protobuf"
+    "sympy"
+  ];
+
+  # Libraries are not linked correctly.
+  buildInputs = [
+    oneDNN
+    re2
+    onnxruntime-genai.protobuf
+    onnxruntime-genai.onnxruntime
+  ] ++ lib.optionals onnxruntime-genai.passthru.cudaSupport (with onnxruntime-genai.passthru.cudaPackages; [
+    libcublas # libcublasLt.so.XX libcublas.so.XX
+    libcurand # libcurand.so.XX
+    libcufft # libcufft.so.XX
+    cudnn # libcudnn.soXX
+    cuda_cudart # libcudart.so.XX
+  ]);
+
+  propagatedBuildInputs = [
+    coloredlogs
+    # flatbuffers
+    numpy
+    packaging
+    # protobuf
+    # sympy
+  ];
+
+  meta = onnxruntime-genai.meta;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d66f3e35373e..6d65e76aa4a5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5607,6 +5607,10 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Foundation;
   };
 
+  onnxruntime-genai = callPackage ../by-name/on/onnxruntime-genai/package.nix {
+    inherit (darwin.apple_sdk.frameworks) Foundation;
+  };
+
   xkbd = callPackage ../applications/misc/xkbd { };
 
   libpsm2 = callPackage ../os-specific/linux/libpsm2 { };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 09df81c93322..3ff6f0eb07d7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9423,6 +9423,13 @@ self: super: with self; {
     };
   };
 
+  onnxruntime-genai = callPackage ../development/python-modules/onnxruntime-genai {
+    onnxruntime-genai = pkgs.onnxruntime-genai.override {
+      python3Packages = self;
+      pythonSupport = true;
+    };
+  };
+
   onnxruntime-tools = callPackage ../development/python-modules/onnxruntime-tools { };
 
   onvif-zeep = callPackage ../development/python-modules/onvif-zeep { };
