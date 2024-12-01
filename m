From: "blenderfreaky" <blenderfreaky@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/17] adaptivecpp: init at 24.06.0
Date: Sun, 01 Dec 2024 22:22:44 +0000
Message-ID: <360893.patch.12e1b805a055@nixpkgs.nixlore.dev>
In-Reply-To: <360893@nixpkgs.nixlore.dev>
References: <360893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360893/commits/12e1b805a0558e3d88f1066313f29bfc1ebcd0b5
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds adaptivecpp, based on opensycl package.
Updated to newest version and to use LLVM 17 and ROCm 6.
---
 .../compilers/adaptivecpp/default.nix         | 103 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   3 +
 2 files changed, 106 insertions(+)
 create mode 100644 pkgs/development/compilers/adaptivecpp/default.nix

diff --git a/pkgs/development/compilers/adaptivecpp/default.nix b/pkgs/development/compilers/adaptivecpp/default.nix
new file mode 100644
index 000000000000..b06cf412b7e9
--- /dev/null
+++ b/pkgs/development/compilers/adaptivecpp/default.nix
@@ -0,0 +1,103 @@
+{
+  lib,
+  fetchFromGitHub,
+  llvmPackages_17,
+  lld_17,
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
+}:
+let
+  inherit (llvmPackages) stdenv;
+  rocmPackages = rocmPackages_6;
+  llvmPackages = llvmPackages_17;
+  lld = lld_17;
+in
+stdenv.mkDerivation rec {
+  pname = "adaptivecpp";
+  version = "24.06.0";
+
+  src = fetchFromGitHub {
+    owner = "AdaptiveCpp";
+    repo = "AdaptiveCpp";
+    rev = "v${version}";
+    sha256 = "sha256-TPa2DT66bGQ9VfSXaFUDuE5ng5x5fiLC2bqQ+ZVo9LQ=";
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
+      llvmPackages.openmp
+      llvmPackages.libclang.dev
+      llvmPackages.llvm
+    ]
+    ++ lib.optionals rocmSupport [
+      rocmPackages.clr
+      rocmPackages.rocm-runtime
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
+    ]
+    ++ lib.optionals (lib.versionAtLeast version "24") [
+      (lib.cmakeBool "WITH_OPENCL_BACKEND" openclSupport)
+    ];
+
+  # this hardening option breaks rocm builds
+  hardeningDisable = [ "zerocallusedregs" ];
+
+  postFixup =
+    ''
+      wrapProgram $out/bin/syclcc-clang \
+        --prefix PATH : ${
+          lib.makeBinPath [
+            python3
+            lld
+          ]
+        } \
+        --add-flags "-L${llvmPackages.openmp}/lib" \
+        --add-flags "-I${llvmPackages.openmp.dev}/include" \
+    ''
+    + lib.optionalString rocmSupport ''
+      --add-flags "--rocm-device-lib-path=${rocmPackages.rocm-device-libs}/amdgcn/bitcode"
+    '';
+
+  meta = with lib; {
+    homepage = "https://github.com/AdaptiveCpp/AdaptiveCpp";
+    description = "Multi-backend implementation of SYCL for CPUs and GPUs";
+    maintainers = with maintainers; [ yboettcher ];
+    license = licenses.bsd2;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bb4126e3f906..bb1818bde2a7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5884,6 +5884,9 @@ with pkgs;
   semeru-bin = semeru-bin-21;
   semeru-jre-bin = semeru-jre-bin-21;
 
+  adaptivecpp = darwin.apple_sdk_11_0.callPackage ../development/compilers/adaptivecpp { };
+  adaptivecppWithRocm = adaptivecpp.override { rocmSupport = true; };
+
   adoptopenjdk-icedtea-web = callPackage ../development/compilers/adoptopenjdk-icedtea-web {
     jdk = jdk8;
   };
