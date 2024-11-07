From: "Bart van der Braak" <bart@vanderbraak.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] linuxPackages.yt6801: callPackage and format
Date: Thu, 07 Nov 2024 23:01:41 +0000
Message-ID: <354347.patch.7af472a7823f@nixpkgs.nixlore.dev>
In-Reply-To: <354347@nixpkgs.nixlore.dev>
References: <354347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354347/commits/7af472a7823ff29db95d6bcc9b1147a6237af7f6
X-GitHub-Login: bartvdbraak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Create option to call package yt6801,  use formatter
and remove username from maintainers
---
 pkgs/os-specific/linux/yt6801/default.nix | 39 +++++++++++++++--------
 pkgs/top-level/linux-kernels.nix          |  2 ++
 2 files changed, 28 insertions(+), 13 deletions(-)

diff --git a/pkgs/os-specific/linux/yt6801/default.nix b/pkgs/os-specific/linux/yt6801/default.nix
index 718af5ddb417..600bb4bdd4bb 100644
--- a/pkgs/os-specific/linux/yt6801/default.nix
+++ b/pkgs/os-specific/linux/yt6801/default.nix
@@ -1,4 +1,10 @@
-{ kernel, stdenv, lib, fetchzip, bc }:
+{
+  kernel,
+  stdenv,
+  lib,
+  fetchzip,
+  bc,
+}:
 
 stdenv.mkDerivation rec {
   pname = "yt6801";
@@ -9,7 +15,10 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-oz6CeOUN6QWKXxe3WUZljhGDTFArsknjzBuQ4IchGeU=";
   };
 
-  hardeningDisable = [ "pic" "format" ];
+  hardeningDisable = [
+    "pic"
+    "format"
+  ];
   KERNELDIR = "${kernel.dev}/lib/modules/${kernel.modDirVersion}";
   nativeBuildInputs = [ bc ] ++ kernel.moduleBuildDependencies;
 
@@ -17,15 +26,17 @@ stdenv.mkDerivation rec {
 
   buildFlags = [ "modules" ];
 
-  makeFlags = [
-    "ARCH=${stdenv.hostPlatform.linuxArch}"
-    "KSRC_BASE=${KERNELDIR}"
-    "KSRC=${KERNELDIR}/build"
-    "KDST=kernel/drivers/net/ethernet/motorcomm"
-    "INSTALL_MOD_PATH=${placeholder "out"}"
-  ] ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
-    "CROSS_COMPILE=${stdenv.cc.targetPrefix}"
-  ];
+  makeFlags =
+    [
+      "ARCH=${stdenv.hostPlatform.linuxArch}"
+      "KSRC_BASE=${KERNELDIR}"
+      "KSRC=${KERNELDIR}/build"
+      "KDST=kernel/drivers/net/ethernet/motorcomm"
+      "INSTALL_MOD_PATH=${placeholder "out"}"
+    ]
+    ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
+      "CROSS_COMPILE=${stdenv.cc.targetPrefix}"
+    ];
 
   installPhase = ''
     mkdir -p $out/lib/modules/${kernel.modDirVersion}/kernel/drivers/net/ethernet/motorcomm
@@ -37,8 +48,10 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "Motorcomm yt6801 Network Interface Card driver";
     homepage = "https://www.motor-comm.com/product/ethernet-control-chip";
-    license = with licenses; [ gpl2Plus gpl2Only ];
+    license = with licenses; [
+      gpl2Plus
+      gpl2Only
+    ];
     platforms = platforms.linux;
-    maintainers = with maintainers; [ bartvdbraak ];
   };
 }
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 327ac3eb160d..f852fc4c4971 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -558,6 +558,8 @@ in {
 
     xpadneo = callPackage ../os-specific/linux/xpadneo { };
 
+    yt6801 = callPackage ../os-specific/linux/yt6801 { };
+
     ithc = callPackage ../os-specific/linux/ithc { };
 
     ryzen-smu = callPackage ../os-specific/linux/ryzen-smu { };
