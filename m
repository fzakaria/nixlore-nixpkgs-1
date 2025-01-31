From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] faiss: move to by-name
Date: Fri, 31 Jan 2025 08:10:58 +0000
Message-ID: <378223.patch.97ffcf946ac5@nixpkgs.nixlore.dev>
In-Reply-To: <378223@nixpkgs.nixlore.dev>
References: <378223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378223/commits/97ffcf946ac5fd43a349995e7e975f89ab28b859
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/faiss/package.nix             | 120 ++++++++++++++++++
 .../libraries/science/math/faiss/default.nix  | 120 ------------------
 pkgs/top-level/all-packages.nix               |   4 -
 pkgs/top-level/python-packages.nix            |   2 +-
 4 files changed, 121 insertions(+), 125 deletions(-)
 create mode 100644 pkgs/by-name/fa/faiss/package.nix
 delete mode 100644 pkgs/development/libraries/science/math/faiss/default.nix

diff --git a/pkgs/by-name/fa/faiss/package.nix b/pkgs/by-name/fa/faiss/package.nix
new file mode 100644
index 000000000000..7747113259fb
--- /dev/null
+++ b/pkgs/by-name/fa/faiss/package.nix
@@ -0,0 +1,120 @@
+{
+  lib,
+  config,
+  fetchFromGitHub,
+  stdenv,
+  cmake,
+  cudaPackages ? { },
+  cudaSupport ? config.cudaSupport,
+  pythonSupport ? true,
+  python3Packages,
+  llvmPackages,
+  blas,
+  swig,
+  autoAddDriverRunpath,
+  optLevel ?
+    let
+      optLevels =
+        lib.optionals stdenv.hostPlatform.avx2Support [ "avx2" ]
+        ++ lib.optionals stdenv.hostPlatform.sse4_1Support [ "sse4" ]
+        ++ [ "generic" ];
+    in
+    # Choose the maximum available optimization level
+    builtins.head optLevels,
+}@inputs:
+
+let
+  pname = "faiss";
+  version = "1.9.0";
+
+  inherit (cudaPackages) flags backendStdenv;
+
+  stdenv = if cudaSupport then backendStdenv else inputs.stdenv;
+
+  cudaComponents = with cudaPackages; [
+    cuda_cudart # cuda_runtime.h
+    libcublas
+    libcurand
+    cuda_cccl
+
+    # cuda_profiler_api.h
+    (cudaPackages.cuda_profiler_api or cudaPackages.cuda_nvprof)
+  ];
+in
+stdenv.mkDerivation {
+  inherit pname version;
+
+  outputs = [ "out" ] ++ lib.optionals pythonSupport [ "dist" ];
+
+  src = fetchFromGitHub {
+    owner = "facebookresearch";
+    repo = "faiss";
+    tag = "v${version}";
+    hash = "sha256-P8TynU6jz5NbcWLdI7n4LX5Gdz0Ks72bmOzQ3LGjQCQ=";
+  };
+
+  postPatch = lib.optionalString pythonSupport ''
+    substituteInPlace faiss/python/loader.py \
+      --replace-fail \
+      "# platform-dependent legacy fallback using numpy.distutils.cpuinfo" \
+      "return False"
+  '';
+
+  nativeBuildInputs =
+    [ cmake ]
+    ++ lib.optionals cudaSupport [
+      cudaPackages.cuda_nvcc
+      autoAddDriverRunpath
+    ]
+    ++ lib.optionals pythonSupport [
+      python3Packages.python
+      python3Packages.setuptools
+      python3Packages.pip
+    ];
+
+  buildInputs =
+    [
+      blas
+      swig
+    ]
+    ++ lib.optionals pythonSupport [ python3Packages.numpy ]
+    ++ lib.optionals stdenv.cc.isClang [ llvmPackages.openmp ]
+    ++ lib.optionals cudaSupport cudaComponents;
+
+  cmakeFlags =
+    [
+      (lib.cmakeBool "FAISS_ENABLE_GPU" cudaSupport)
+      (lib.cmakeBool "FAISS_ENABLE_PYTHON" pythonSupport)
+      (lib.cmakeFeature "FAISS_OPT_LEVEL" optLevel)
+    ]
+    ++ lib.optionals cudaSupport [
+      (lib.cmakeFeature "CMAKE_CUDA_ARCHITECTURES" flags.cmakeCudaArchitecturesString)
+    ];
+
+  buildFlags = [ "faiss" ] ++ lib.optionals pythonSupport [ "swigfaiss" ];
+
+  # pip wheel->pip install commands copied over from opencv4
+
+  postBuild = lib.optionalString pythonSupport ''
+    (cd faiss/python &&
+     python -m pip wheel --verbose --no-index --no-deps --no-clean --no-build-isolation --wheel-dir dist .)
+  '';
+
+  postInstall = lib.optionalString pythonSupport ''
+    mkdir "$dist"
+    cp faiss/python/dist/*.whl "$dist/"
+  '';
+
+  passthru = {
+    inherit cudaSupport cudaPackages pythonSupport;
+  };
+
+  meta = {
+    description = "Library for efficient similarity search and clustering of dense vectors by Facebook Research";
+    mainProgram = "demo_ivfpq_indexing";
+    homepage = "https://github.com/facebookresearch/faiss";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ SomeoneSerge ];
+  };
+}
diff --git a/pkgs/development/libraries/science/math/faiss/default.nix b/pkgs/development/libraries/science/math/faiss/default.nix
deleted file mode 100644
index 2f635fa7bd53..000000000000
--- a/pkgs/development/libraries/science/math/faiss/default.nix
+++ /dev/null
@@ -1,120 +0,0 @@
-{
-  lib,
-  config,
-  fetchFromGitHub,
-  stdenv,
-  cmake,
-  cudaPackages ? { },
-  cudaSupport ? config.cudaSupport,
-  pythonSupport ? true,
-  pythonPackages,
-  llvmPackages,
-  blas,
-  swig,
-  autoAddDriverRunpath,
-  optLevel ?
-    let
-      optLevels =
-        lib.optionals stdenv.hostPlatform.avx2Support [ "avx2" ]
-        ++ lib.optionals stdenv.hostPlatform.sse4_1Support [ "sse4" ]
-        ++ [ "generic" ];
-    in
-    # Choose the maximum available optimization level
-    builtins.head optLevels,
-}@inputs:
-
-let
-  pname = "faiss";
-  version = "1.9.0";
-
-  inherit (cudaPackages) flags backendStdenv;
-
-  stdenv = if cudaSupport then backendStdenv else inputs.stdenv;
-
-  cudaComponents = with cudaPackages; [
-    cuda_cudart # cuda_runtime.h
-    libcublas
-    libcurand
-    cuda_cccl
-
-    # cuda_profiler_api.h
-    (cudaPackages.cuda_profiler_api or cudaPackages.cuda_nvprof)
-  ];
-in
-stdenv.mkDerivation {
-  inherit pname version;
-
-  outputs = [ "out" ] ++ lib.optionals pythonSupport [ "dist" ];
-
-  src = fetchFromGitHub {
-    owner = "facebookresearch";
-    repo = "faiss";
-    tag = "v${version}";
-    hash = "sha256-P8TynU6jz5NbcWLdI7n4LX5Gdz0Ks72bmOzQ3LGjQCQ=";
-  };
-
-  postPatch = lib.optionalString pythonSupport ''
-    substituteInPlace faiss/python/loader.py \
-      --replace-fail \
-      "# platform-dependent legacy fallback using numpy.distutils.cpuinfo" \
-      "return False"
-  '';
-
-  nativeBuildInputs =
-    [ cmake ]
-    ++ lib.optionals cudaSupport [
-      cudaPackages.cuda_nvcc
-      autoAddDriverRunpath
-    ]
-    ++ lib.optionals pythonSupport [
-      pythonPackages.python
-      pythonPackages.setuptools
-      pythonPackages.pip
-    ];
-
-  buildInputs =
-    [
-      blas
-      swig
-    ]
-    ++ lib.optionals pythonSupport [ pythonPackages.numpy ]
-    ++ lib.optionals stdenv.cc.isClang [ llvmPackages.openmp ]
-    ++ lib.optionals cudaSupport cudaComponents;
-
-  cmakeFlags =
-    [
-      (lib.cmakeBool "FAISS_ENABLE_GPU" cudaSupport)
-      (lib.cmakeBool "FAISS_ENABLE_PYTHON" pythonSupport)
-      (lib.cmakeFeature "FAISS_OPT_LEVEL" optLevel)
-    ]
-    ++ lib.optionals cudaSupport [
-      (lib.cmakeFeature "CMAKE_CUDA_ARCHITECTURES" flags.cmakeCudaArchitecturesString)
-    ];
-
-  buildFlags = [ "faiss" ] ++ lib.optionals pythonSupport [ "swigfaiss" ];
-
-  # pip wheel->pip install commands copied over from opencv4
-
-  postBuild = lib.optionalString pythonSupport ''
-    (cd faiss/python &&
-     python -m pip wheel --verbose --no-index --no-deps --no-clean --no-build-isolation --wheel-dir dist .)
-  '';
-
-  postInstall = lib.optionalString pythonSupport ''
-    mkdir "$dist"
-    cp faiss/python/dist/*.whl "$dist/"
-  '';
-
-  passthru = {
-    inherit cudaSupport cudaPackages pythonSupport;
-  };
-
-  meta = {
-    description = "Library for efficient similarity search and clustering of dense vectors by Facebook Research";
-    mainProgram = "demo_ivfpq_indexing";
-    homepage = "https://github.com/facebookresearch/faiss";
-    license = lib.licenses.mit;
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ SomeoneSerge ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 609bd3827562..2bea3142503c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17365,10 +17365,6 @@ with pkgs;
     jre = openjdk17;
   };
 
-  faiss = callPackage ../development/libraries/science/math/faiss {
-    pythonPackages = python3Packages;
-  };
-
   faissWithCuda = faiss.override {
     cudaSupport = true;
   };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7375457cbb86..58eb701b3414 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4448,7 +4448,7 @@ self: super: with self; {
   faiss = callPackage ../development/python-modules/faiss {
     faiss-build = pkgs.faiss.override {
       pythonSupport = true;
-      pythonPackages = self;
+      python3Packages = self;
     };
   };
 
