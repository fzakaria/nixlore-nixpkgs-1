From: "Ben Gamari" <ben@smart-cactus.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/30] clr: Rip out hipcc dependency
Date: Thu, 12 Dec 2024 01:59:10 +0000
Message-ID: <364423.patch.f4f45c839de6@nixpkgs.nixlore.dev>
In-Reply-To: <364423@nixpkgs.nixlore.dev>
References: <364423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364423/commits/f4f45c839de625d54c7ad28ce3eb60d27cba16f5
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocm-modules/6/clr/default.nix | 7 ++-----
 pkgs/development/rocm-modules/6/default.nix     | 2 +-
 2 files changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/rocm-modules/6/clr/default.nix b/pkgs/development/rocm-modules/6/clr/default.nix
index b81f86bd5129..cae62b55e32b 100644
--- a/pkgs/development/rocm-modules/6/clr/default.nix
+++ b/pkgs/development/rocm-modules/6/clr/default.nix
@@ -10,7 +10,7 @@
 , perl
 , clang
 , hip-common
-, hipcc
+, llvm
 , rocm-device-libs
 , rocm-comgr
 , rocm-runtime
@@ -79,7 +79,7 @@ in stdenv.mkDerivation (finalAttrs: {
     "-DCLR_BUILD_HIP=ON"
     "-DCLR_BUILD_OCL=ON"
     "-DHIP_COMMON_DIR=${hip-common}"
-    "-DHIPCC_BIN_DIR=${hipcc}/bin"
+    "-DHIPCC_BIN_DIR=${llvm}/bin"
     "-DHIP_PLATFORM=amd"
     "-DPROF_API_HEADER_PATH=${roctracer.src}/inc/ext"
     "-DROCM_PATH=${rocminfo}"
@@ -138,9 +138,6 @@ in stdenv.mkDerivation (finalAttrs: {
   postInstall = ''
     patchShebangs $out/bin
 
-    # hipcc.bin and hipconfig.bin is mysteriously never installed
-    cp -a ${hipcc}/bin/{hipcc.bin,hipconfig.bin} $out/bin
-
     wrapProgram $out/bin/hipcc.bin ${lib.concatStringsSep " " wrapperArgs}
     wrapProgram $out/bin/hipconfig.bin ${lib.concatStringsSep " " wrapperArgs}
     wrapProgram $out/bin/hipcc.pl ${lib.concatStringsSep " " wrapperArgs}
diff --git a/pkgs/development/rocm-modules/6/default.nix b/pkgs/development/rocm-modules/6/default.nix
index 42d0f4b2d6ab..167a9520be05 100644
--- a/pkgs/development/rocm-modules/6/default.nix
+++ b/pkgs/development/rocm-modules/6/default.nix
@@ -91,7 +91,7 @@ in rec {
 
   # Replaces hip, opencl-runtime, and rocclr
   clr = callPackage ./clr {
-    inherit rocmUpdateScript hip-common hipcc rocm-device-libs rocm-comgr rocm-runtime roctracer rocminfo rocm-smi;
+    inherit rocmUpdateScript hip-common rocm-device-libs rocm-comgr rocm-runtime roctracer rocminfo rocm-smi;
     inherit (llvm) clang;
     stdenv = llvm.rocmClangStdenv;
   };
