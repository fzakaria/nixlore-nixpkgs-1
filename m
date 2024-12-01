From: "blenderfreaky" <blenderfreaky@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/17] adaptivecpp: migrate to pkgs/by-name
Date: Sun, 01 Dec 2024 22:22:55 +0000
Message-ID: <360893.patch.dec5eebc2f61@nixpkgs.nixlore.dev>
In-Reply-To: <360893@nixpkgs.nixlore.dev>
References: <360893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360893/commits/dec5eebc2f6180cb6b33e3126aeb77e1cba5eff9
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adaptivecpp/package.nix       | 116 ++++++++++++++++++
 pkgs/by-name/ad/adaptivecpp/tests.nix         |  46 +++++++
 .../compilers/adaptivecpp/default.nix         | 116 ------------------
 .../compilers/adaptivecpp/tests.nix           |  46 -------
 pkgs/top-level/all-packages.nix               |   1 -
 5 files changed, 162 insertions(+), 163 deletions(-)
 create mode 100644 pkgs/by-name/ad/adaptivecpp/package.nix
 create mode 100644 pkgs/by-name/ad/adaptivecpp/tests.nix
 delete mode 100644 pkgs/development/compilers/adaptivecpp/default.nix
 delete mode 100644 pkgs/development/compilers/adaptivecpp/tests.nix

diff --git a/pkgs/by-name/ad/adaptivecpp/package.nix b/pkgs/by-name/ad/adaptivecpp/package.nix
new file mode 100644
index 000000000000..dc5f69e71e9c
--- /dev/null
+++ b/pkgs/by-name/ad/adaptivecpp/package.nix
@@ -0,0 +1,116 @@
+{
+  lib,
+  fetchFromGitHub,
+  llvmPackages_17,
+  python3,
+  cmake,
+  boost,
+  libxml2,
+  libffi,
+  makeWrapper,
+  config,
+  cudaPackages,
+  rocmPackages_6,
+  ompSupport ? true,
+  openclSupport ? false,
+  rocmSupport ? config.rocmSupport,
+  cudaSupport ? config.cudaSupport,
+  autoAddDriverRunpath,
+  callPackage,
+  symlinkJoin,
+  nix-update-script,
+}:
+let
+  inherit (llvmPackages) stdenv;
+  rocmPackages = rocmPackages_6;
+  llvmPackages = llvmPackages_17;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "adaptivecpp";
+  version = "24.10.0";
+
+  src = fetchFromGitHub {
+    owner = "AdaptiveCpp";
+    repo = "AdaptiveCpp";
+    rev = "v${finalAttrs.version}";
+    sha256 = "sha256-ZwHDiwv1ybC+2UhiOe2f7fnfqcul+CD9Uta8PT9ICr4=";
+  };
+
+  # we may be able to get away with just wrapping hipcc and nothing more
+  # this is mainly so that if acpp tries doing <PATH_TO_HIPCC>/../amdgcn/bitcode
+  rocmMerged = symlinkJoin {
+    name = "rocm-merged";
+    paths = with rocmPackages; [
+      clr
+      rocm-core
+      rocm-device-libs
+      rocm-runtime
+    ];
+    buildInputs = [ makeWrapper ];
+    postBuild = ''
+      wrapProgram $out/bin/hipcc \
+        --add-flags "--rocm-device-lib-path=$out/amdgcn/bitcode"
+    '';
+  };
+
+  nativeBuildInputs =
+    [
+      cmake
+      makeWrapper
+    ]
+    ++ lib.optionals cudaSupport [
+      autoAddDriverRunpath
+      cudaPackages.cuda_nvcc
+    ];
+
+  buildInputs =
+    [
+      libxml2
+      libffi
+      boost
+      python3
+      llvmPackages.openmp
+      llvmPackages.libclang.dev
+      llvmPackages.llvm
+    ]
+    ++ lib.optionals cudaSupport [
+      cudaPackages.cuda_cudart
+      (lib.getOutput "stubs" cudaPackages.cuda_cudart)
+    ];
+
+  # adaptivecpp makes use of clangs internal headers. Its cmake does not successfully discover them automatically on nixos, so we supply the path manually
+  cmakeFlags =
+    [
+      "-DCLANG_INCLUDE_PATH=${llvmPackages.libclang.dev}/include"
+      (lib.cmakeBool "WITH_CPU_BACKEND" ompSupport)
+      (lib.cmakeBool "WITH_CUDA_BACKEND" cudaSupport)
+      (lib.cmakeBool "WITH_ROCM_BACKEND" rocmSupport)
+      (lib.cmakeBool "WITH_OPENCL_BACKEND" openclSupport)
+    ]
+    ++ lib.optionals rocmSupport [
+      "-DHIPCC_COMPILER=${finalAttrs.rocmMerged}/bin/hipcc"
+      "-DROCM_PATH=${finalAttrs.rocmMerged}"
+    ];
+
+  # this hardening option breaks rocm builds
+  hardeningDisable = [ "zerocallusedregs" ];
+
+  passthru = {
+    # For tests
+    inherit (finalAttrs) nativeBuildInputs buildInputs;
+
+    tests = {
+      sycl = callPackage ./tests.nix { };
+    };
+
+    updateScript = nix-update-script { };
+  };
+
+  meta = with lib; {
+    homepage = "https://github.com/AdaptiveCpp/AdaptiveCpp";
+    description = "Multi-backend implementation of SYCL for CPUs and GPUs";
+    mainProgram = "acpp";
+    maintainers = with maintainers; [ yboettcher ];
+    license = licenses.bsd2;
+  };
+})
diff --git a/pkgs/by-name/ad/adaptivecpp/tests.nix b/pkgs/by-name/ad/adaptivecpp/tests.nix
new file mode 100644
index 000000000000..572f56696aec
--- /dev/null
+++ b/pkgs/by-name/ad/adaptivecpp/tests.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenv,
+  adaptivecpp,
+  # within the nix sandbox, the tests will likely be unable to access the gpu.
+  # for now we just test omp by default as a sanity check,
+  # however the bulk of work in acpp focuses on the generic target, so we want to switch to that.
+  targetsBuild ? "omp",
+  targetsRun ? "omp",
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "${adaptivecpp.pname}-tests";
+  inherit (adaptivecpp)
+    version
+    src
+    nativeBuildInputs
+    buildInputs
+    ;
+
+  sourceRoot = "${adaptivecpp.src.name}/tests";
+
+  cmakeFlags =
+    [
+      # see above
+      "-DAdaptiveCpp_DIR=${adaptivecpp}/lib/cmake/AdaptiveCpp"
+    ]
+    ++ lib.optionals (targetsBuild != null) [
+      "-DACCP_TARGETS=\"${targetsBuild}\""
+    ];
+
+  doCheck = true;
+  checkPhase = ''
+    # the test runner wants to write to $HOME/.acpp, so we need to have it point to a real directory
+    mkdir home
+    export HOME=`pwd`/home
+
+    ${lib.strings.optionalString (targetsRun != null) "export ACPP_VISIBILITY_MASK=\"${targetsRun}\""}
+    ./sycl_tests
+  '';
+
+  installPhase = "touch $out";
+
+  # currently fails to build
+  # see https://logs.ofborg.org/?key=nixos/nixpkgs.360893&attempt_id=3b1feb45-0b7d-4cf1-8e38-917afcc12c67
+  meta.broken = stdenv.isDarwin;
+})
diff --git a/pkgs/development/compilers/adaptivecpp/default.nix b/pkgs/development/compilers/adaptivecpp/default.nix
deleted file mode 100644
index dc5f69e71e9c..000000000000
--- a/pkgs/development/compilers/adaptivecpp/default.nix
+++ /dev/null
@@ -1,116 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  llvmPackages_17,
-  python3,
-  cmake,
-  boost,
-  libxml2,
-  libffi,
-  makeWrapper,
-  config,
-  cudaPackages,
-  rocmPackages_6,
-  ompSupport ? true,
-  openclSupport ? false,
-  rocmSupport ? config.rocmSupport,
-  cudaSupport ? config.cudaSupport,
-  autoAddDriverRunpath,
-  callPackage,
-  symlinkJoin,
-  nix-update-script,
-}:
-let
-  inherit (llvmPackages) stdenv;
-  rocmPackages = rocmPackages_6;
-  llvmPackages = llvmPackages_17;
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "adaptivecpp";
-  version = "24.10.0";
-
-  src = fetchFromGitHub {
-    owner = "AdaptiveCpp";
-    repo = "AdaptiveCpp";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-ZwHDiwv1ybC+2UhiOe2f7fnfqcul+CD9Uta8PT9ICr4=";
-  };
-
-  # we may be able to get away with just wrapping hipcc and nothing more
-  # this is mainly so that if acpp tries doing <PATH_TO_HIPCC>/../amdgcn/bitcode
-  rocmMerged = symlinkJoin {
-    name = "rocm-merged";
-    paths = with rocmPackages; [
-      clr
-      rocm-core
-      rocm-device-libs
-      rocm-runtime
-    ];
-    buildInputs = [ makeWrapper ];
-    postBuild = ''
-      wrapProgram $out/bin/hipcc \
-        --add-flags "--rocm-device-lib-path=$out/amdgcn/bitcode"
-    '';
-  };
-
-  nativeBuildInputs =
-    [
-      cmake
-      makeWrapper
-    ]
-    ++ lib.optionals cudaSupport [
-      autoAddDriverRunpath
-      cudaPackages.cuda_nvcc
-    ];
-
-  buildInputs =
-    [
-      libxml2
-      libffi
-      boost
-      python3
-      llvmPackages.openmp
-      llvmPackages.libclang.dev
-      llvmPackages.llvm
-    ]
-    ++ lib.optionals cudaSupport [
-      cudaPackages.cuda_cudart
-      (lib.getOutput "stubs" cudaPackages.cuda_cudart)
-    ];
-
-  # adaptivecpp makes use of clangs internal headers. Its cmake does not successfully discover them automatically on nixos, so we supply the path manually
-  cmakeFlags =
-    [
-      "-DCLANG_INCLUDE_PATH=${llvmPackages.libclang.dev}/include"
-      (lib.cmakeBool "WITH_CPU_BACKEND" ompSupport)
-      (lib.cmakeBool "WITH_CUDA_BACKEND" cudaSupport)
-      (lib.cmakeBool "WITH_ROCM_BACKEND" rocmSupport)
-      (lib.cmakeBool "WITH_OPENCL_BACKEND" openclSupport)
-    ]
-    ++ lib.optionals rocmSupport [
-      "-DHIPCC_COMPILER=${finalAttrs.rocmMerged}/bin/hipcc"
-      "-DROCM_PATH=${finalAttrs.rocmMerged}"
-    ];
-
-  # this hardening option breaks rocm builds
-  hardeningDisable = [ "zerocallusedregs" ];
-
-  passthru = {
-    # For tests
-    inherit (finalAttrs) nativeBuildInputs buildInputs;
-
-    tests = {
-      sycl = callPackage ./tests.nix { };
-    };
-
-    updateScript = nix-update-script { };
-  };
-
-  meta = with lib; {
-    homepage = "https://github.com/AdaptiveCpp/AdaptiveCpp";
-    description = "Multi-backend implementation of SYCL for CPUs and GPUs";
-    mainProgram = "acpp";
-    maintainers = with maintainers; [ yboettcher ];
-    license = licenses.bsd2;
-  };
-})
diff --git a/pkgs/development/compilers/adaptivecpp/tests.nix b/pkgs/development/compilers/adaptivecpp/tests.nix
deleted file mode 100644
index 572f56696aec..000000000000
--- a/pkgs/development/compilers/adaptivecpp/tests.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  lib,
-  stdenv,
-  adaptivecpp,
-  # within the nix sandbox, the tests will likely be unable to access the gpu.
-  # for now we just test omp by default as a sanity check,
-  # however the bulk of work in acpp focuses on the generic target, so we want to switch to that.
-  targetsBuild ? "omp",
-  targetsRun ? "omp",
-}:
-stdenv.mkDerivation (finalAttrs: {
-  pname = "${adaptivecpp.pname}-tests";
-  inherit (adaptivecpp)
-    version
-    src
-    nativeBuildInputs
-    buildInputs
-    ;
-
-  sourceRoot = "${adaptivecpp.src.name}/tests";
-
-  cmakeFlags =
-    [
-      # see above
-      "-DAdaptiveCpp_DIR=${adaptivecpp}/lib/cmake/AdaptiveCpp"
-    ]
-    ++ lib.optionals (targetsBuild != null) [
-      "-DACCP_TARGETS=\"${targetsBuild}\""
-    ];
-
-  doCheck = true;
-  checkPhase = ''
-    # the test runner wants to write to $HOME/.acpp, so we need to have it point to a real directory
-    mkdir home
-    export HOME=`pwd`/home
-
-    ${lib.strings.optionalString (targetsRun != null) "export ACPP_VISIBILITY_MASK=\"${targetsRun}\""}
-    ./sycl_tests
-  '';
-
-  installPhase = "touch $out";
-
-  # currently fails to build
-  # see https://logs.ofborg.org/?key=nixos/nixpkgs.360893&attempt_id=3b1feb45-0b7d-4cf1-8e38-917afcc12c67
-  meta.broken = stdenv.isDarwin;
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 71d67d25fa36..8521c7748579 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5884,7 +5884,6 @@ with pkgs;
   semeru-bin = semeru-bin-21;
   semeru-jre-bin = semeru-jre-bin-21;
 
-  adaptivecpp = darwin.apple_sdk_11_0.callPackage ../development/compilers/adaptivecpp { };
   adaptivecppWithRocm = adaptivecpp.override { rocmSupport = true; };
 
   adoptopenjdk-icedtea-web = callPackage ../development/compilers/adoptopenjdk-icedtea-web {
