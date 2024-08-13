From: "Panakotta00" <panakotta00@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sdrplay: 3.07.1 -> 3.15.2
Date: Tue, 13 Aug 2024 19:47:42 +0000
Message-ID: <334459.patch.da0370c898de@nixpkgs.nixlore.dev>
In-Reply-To: <334459@nixpkgs.nixlore.dev>
References: <334459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334459/commits/da0370c898de1d4ed38ca14917ee2f9daf16dbf8
X-GitHub-Login: Panakotta00
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update SDRplay API version to 3.15.2 and add udev-rules file to package.
---
 pkgs/by-name/sd/sdrplay/package.nix | 46 +++++++++++++++--------------
 1 file changed, 24 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/sd/sdrplay/package.nix b/pkgs/by-name/sd/sdrplay/package.nix
index c3532f5fe4ea..27c4dfe7fc62 100644
--- a/pkgs/by-name/sd/sdrplay/package.nix
+++ b/pkgs/by-name/sd/sdrplay/package.nix
@@ -3,41 +3,43 @@
   lib,
   fetchurl,
   autoPatchelfHook,
+  writeText,
   udev,
   libusb1,
 }:
 let
   arch =
-    if stdenv.hostPlatform.isx86_64 then
-      "x86_64"
-    else if stdenv.hostPlatform.isi686 then
-      "i686"
-    else if stdenv.hostPlatform.isAarch64 then
-      "aarch64"
+    if stdenv.isx86_64 then
+      "amd64"
+    else if stdenv.isi686 then
+      "amd64"
+    else if stdenv.isAarch64 then
+      "arm64"
+    else if stdenv.isAarch32 then
+      "armhf"
     else
       throw "unsupported architecture";
 
-  version = "3.07.1";
+  version = "3.15.2";
 
-  srcs = rec {
-    aarch64 = {
-      url = "https://www.sdrplay.com/software/SDRplay_RSP_API-ARM64-${version}.run";
-      hash = "sha256-GJPFW6W8Ke4mnczcSLFYfioOMGCfFn2/EIA07VnmVGY=";
-    };
-
-    x86_64 = {
-      url = "https://www.sdrplay.com/software/SDRplay_RSP_API-Linux-${version}.run";
-      sha256 = "1a25c7rsdkcjxr7ffvx2lwj7fxdbslg9qhr8ghaq1r53rcrqgzmf";
-    };
-
-    i686 = x86_64;
-  };
+  udev_rules = writeText "66-sdrplay.rules" ''
+    SUBSYSTEM=="usb",ENV{DEVTYPE}=="usb_device",ATTRS{idVendor}=="1df7",ATTRS{idProduct}=="2500",MODE:="0666"
+    SUBSYSTEM=="usb",ENV{DEVTYPE}=="usb_device",ATTRS{idVendor}=="1df7",ATTRS{idProduct}=="3000",MODE:="0666"
+    SUBSYSTEM=="usb",ENV{DEVTYPE}=="usb_device",ATTRS{idVendor}=="1df7",ATTRS{idProduct}=="3010",MODE:="0666"
+    SUBSYSTEM=="usb",ENV{DEVTYPE}=="usb_device",ATTRS{idVendor}=="1df7",ATTRS{idProduct}=="3020",MODE:="0666"
+    SUBSYSTEM=="usb",ENV{DEVTYPE}=="usb_device",ATTRS{idVendor}=="1df7",ATTRS{idProduct}=="3030",MODE:="0666"
+    SUBSYSTEM=="usb",ENV{DEVTYPE}=="usb_device",ATTRS{idVendor}=="1df7",ATTRS{idProduct}=="3050",MODE:="0666"
+    SUBSYSTEM=="usb",ENV{DEVTYPE}=="usb_device",ATTRS{idVendor}=="1df7",ATTRS{idProduct}=="3060",MODE:="0666"
+  '';
 in
 stdenv.mkDerivation rec {
   pname = "sdrplay";
   inherit version;
 
-  src = fetchurl srcs."${arch}";
+  src = fetchurl {
+    url = "https://www.sdrplay.com/software/SDRplay_RSP_API-Linux-${version}.run";
+    hash = "sha256-OpfKdkJju+dvsPIiDmQIlCNX6IZMGeFAim1ph684L+M=";
+  };
 
   nativeBuildInputs = [ autoPatchelfHook ];
 
@@ -65,7 +67,7 @@ stdenv.mkDerivation rec {
     ln -s "$out/lib/$libName.so.$majorVersion" "$out/lib/$libName.so"
     cp "${arch}/sdrplay_apiService" $out/bin/
     cp -r inc/* $out/include/
-    cp 66-mirics.rules $out/lib/udev/rules.d/
+    ln -s $udev_rules $out/lib/udev/rules.d/66-sdrplay.rules
   '';
 
   meta = with lib; {
