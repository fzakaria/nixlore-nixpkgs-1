From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mdk-sdk: format
Date: Thu, 05 Dec 2024 18:43:13 +0000
Message-ID: <362163.patch.f968abfcfa18@nixpkgs.nixlore.dev>
In-Reply-To: <362163@nixpkgs.nixlore.dev>
References: <362163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362163/commits/f968abfcfa185cfacb7439baa87cf8c446cb571f
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdk-sdk/package.nix | 47 +++++++++++++++++++++++------
 1 file changed, 38 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/md/mdk-sdk/package.nix b/pkgs/by-name/md/mdk-sdk/package.nix
index ae41f07525a6..d193633e639a 100644
--- a/pkgs/by-name/md/mdk-sdk/package.nix
+++ b/pkgs/by-name/md/mdk-sdk/package.nix
@@ -1,8 +1,24 @@
-{ lib, stdenv, fetchurl, autoPatchelfHook
-, alsa-lib, gcc-unwrapped, libX11, libcxx, libdrm, libglvnd, libpulseaudio, libxcb, mesa, wayland, xz, zlib
-, libva, libvdpau, addDriverRunpath
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoPatchelfHook,
+  alsa-lib,
+  gcc-unwrapped,
+  libX11,
+  libcxx,
+  libdrm,
+  libglvnd,
+  libpulseaudio,
+  libxcb,
+  mesa,
+  wayland,
+  xz,
+  zlib,
+  libva,
+  libvdpau,
+  addDriverRunpath,
 }:
-
 stdenv.mkDerivation rec {
   pname = "mdk-sdk";
   version = "0.30.0";
@@ -15,11 +31,24 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ autoPatchelfHook ];
 
   buildInputs = [
-    alsa-lib gcc-unwrapped libX11 libcxx libdrm libglvnd libpulseaudio libxcb mesa wayland xz zlib
+    alsa-lib
+    gcc-unwrapped
+    libX11
+    libcxx
+    libdrm
+    libglvnd
+    libpulseaudio
+    libxcb
+    mesa
+    wayland
+    xz
+    zlib
   ];
 
   appendRunpaths = lib.makeLibraryPath [
-    libva libvdpau addDriverRunpath.driverLink
+    libva
+    libvdpau
+    addDriverRunpath.driverLink
   ];
 
   installPhase = ''
@@ -34,11 +63,11 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "multimedia development kit";
     homepage = "https://github.com/wang-bin/mdk-sdk";
-    license = licenses.unfree;
-    maintainers = with maintainers; [ orivej ];
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ orivej ];
     platforms = [ "x86_64-linux" ];
   };
 }
