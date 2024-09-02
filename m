From: "sanana" <umutinanerdogan@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] limine: 7.9.1 -> 8.0.9
Date: Mon, 02 Sep 2024 07:19:31 +0000
Message-ID: <338953.patch.1cdf8b04db02@nixpkgs.nixlore.dev>
In-Reply-To: <338953@nixpkgs.nixlore.dev>
References: <338953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338953/commits/1cdf8b04db024e0b75ef738b20463fd484324a16
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/limine/package.nix | 40 ++++++++++++++++++++++++------
 1 file changed, 33 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/li/limine/package.nix b/pkgs/by-name/li/limine/package.nix
index eade9bd2d631..83aa8b43b22c 100644
--- a/pkgs/by-name/li/limine/package.nix
+++ b/pkgs/by-name/li/limine/package.nix
@@ -9,10 +9,23 @@
   llvmPackages
 , mtools
 , nasm
+  # Optional features
+, enableAllTargets ? true
+, x86Support ? enableAllTargets || stdenv.targetPlatform.isx86
+, x86BiosSupport ? enableAllTargets || x86Support
+, x86BiosCdSupport ? enableAllTargets || x86BiosSupport
+, x86BiosPxeSupport ? enableAllTargets || x86BiosSupport
+, x86UefiSupport ? enableAllTargets || x86Support
+, x86_32UefiSupport ? enableAllTargets || x86UefiSupport
+, x86_64UefiSupport ? enableAllTargets || x86UefiSupport
+, aarch64UefiSupport ? enableAllTargets || stdenv.targetPlatform.isAarch64
+, riscv64UefiSupport ? enableAllTargets || stdenv.targetPlatform.isRiscV64
+, loongArch64UefiSupport ? enableAllTargets || stdenv.targetPlatform.isLoongArch64
+, uefiCdSupport ? enableAllTargets
 }:
 
 let
-  version = "7.9.1";
+  version = "8.0.9";
 in
 # The output of the derivation is a tool to create bootable images using Limine
 # as bootloader for various platforms and corresponding binary and helper files.
@@ -24,20 +37,33 @@ stdenv.mkDerivation {
   # Packaging that in Nix is very cumbersome.
   src = fetchurl {
     url = "https://github.com/limine-bootloader/limine/releases/download/v${version}/limine-${version}.tar.gz";
-    sha256 = "sha256-cR6ilV5giwvbqUoOGbnXQnqZzUz/oL7OGZPYNoFKvy0=";
+    sha256 = "sha256-1UC/vrlPZyxcwWNlYU0+xby7VfX+dhpSSKtRZyA6tdU=";
   };
 
+  hardeningDisable = [
+    # clang for riscv does not support this
+    "zerocallusedregs"
+  ];
+
   nativeBuildInputs = [
     llvmPackages.bintools
     # gcc is used for the host tool, while clang is used for the bootloader.
     llvmPackages.clang
     llvmPackages.lld
-    mtools
-    nasm
-  ];
+  ] ++
+    lib.optional x86Support nasm ++
+    lib.optional uefiCdSupport mtools;
 
   configureFlags = [
-    "--enable-all"
+    (lib.enableFeature x86BiosCdSupport "bios-cd")
+    (lib.enableFeature x86BiosPxeSupport "bios-pxe")
+    (lib.enableFeature x86BiosSupport "bios")
+    (lib.enableFeature x86_32UefiSupport "uefi-ia32")
+    (lib.enableFeature x86_64UefiSupport "uefi-x86_64")
+    (lib.enableFeature aarch64UefiSupport "uefi-aarch64")
+    (lib.enableFeature riscv64UefiSupport "uefi-riscv64")
+    (lib.enableFeature loongArch64UefiSupport "uefi-loongarch64")
+    (lib.enableFeature uefiCdSupport "uefi-cd")
   ];
 
   installFlags = [ "destdir=$out" "manprefix=/share" ];
@@ -55,7 +81,7 @@ stdenv.mkDerivation {
       licenses.mit # limine-efi, stb
       licenses.zlib # tinf
     ];
-    # The platforms on that the Liminine binary and helper tools can run, not
+    # The platforms on that the Limine binary and helper tools can run, not
     # necessarily the platforms for that bootable images can be created.
     platforms = platforms.unix;
     badPlatforms = platforms.darwin;
