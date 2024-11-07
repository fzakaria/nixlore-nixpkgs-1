From: "Bart van der Braak" <bart@vanderbraak.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] linuxPackages.yt6801: remove unused components
Date: Thu, 07 Nov 2024 23:01:42 +0000
Message-ID: <354347.patch.40612787613f@nixpkgs.nixlore.dev>
In-Reply-To: <354347@nixpkgs.nixlore.dev>
References: <354347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354347/commits/40612787613fff876d530fb17e7fd336e7c9897f
X-GitHub-Login: bartvdbraak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removes some unused inputs, dependencies,
variables and simplifies install phase.
---
 pkgs/os-specific/linux/yt6801/default.nix | 20 +++++++-------------
 1 file changed, 7 insertions(+), 13 deletions(-)

diff --git a/pkgs/os-specific/linux/yt6801/default.nix b/pkgs/os-specific/linux/yt6801/default.nix
index 600bb4bdd4bb..8c040ac77c86 100644
--- a/pkgs/os-specific/linux/yt6801/default.nix
+++ b/pkgs/os-specific/linux/yt6801/default.nix
@@ -3,24 +3,21 @@
   stdenv,
   lib,
   fetchzip,
-  bc,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "yt6801";
   version = "1.0.29";
 
   src = fetchzip {
     url = "https://www.motor-comm.com/Public/Uploads/uploadfile/files/20240812/yt6801-linux-driver-1.0.29.zip";
     sha256 = "sha256-oz6CeOUN6QWKXxe3WUZljhGDTFArsknjzBuQ4IchGeU=";
+    stripRoot = false;
   };
 
-  hardeningDisable = [
-    "pic"
-    "format"
-  ];
-  KERNELDIR = "${kernel.dev}/lib/modules/${kernel.modDirVersion}";
-  nativeBuildInputs = [ bc ] ++ kernel.moduleBuildDependencies;
+  nativeBuildInputs = kernel.moduleBuildDependencies;
+
+  preConfigure = "cd src";
 
   configurePhase = "true";
 
@@ -29,10 +26,7 @@ stdenv.mkDerivation rec {
   makeFlags =
     [
       "ARCH=${stdenv.hostPlatform.linuxArch}"
-      "KSRC_BASE=${KERNELDIR}"
-      "KSRC=${KERNELDIR}/build"
-      "KDST=kernel/drivers/net/ethernet/motorcomm"
-      "INSTALL_MOD_PATH=${placeholder "out"}"
+      "KSRC=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
     ]
     ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
       "CROSS_COMPILE=${stdenv.cc.targetPrefix}"
@@ -40,7 +34,7 @@ stdenv.mkDerivation rec {
 
   installPhase = ''
     mkdir -p $out/lib/modules/${kernel.modDirVersion}/kernel/drivers/net/ethernet/motorcomm
-    find . -name "*.ko" -exec cp {} $out/lib/modules/${kernel.modDirVersion}/kernel/drivers/net/ethernet/motorcomm/ \;
+    cp src/yt6801.ko $out/lib/modules/${kernel.modDirVersion}/kernel/drivers/net/ethernet/motorcomm/
   '';
 
   enableParallelBuilding = true;
