From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_60/66]_gst=5Fall=5F1.gst-vaapi:_1.24.10_=E2=86=92_1.26.0?=
Date: Thu, 27 Mar 2025 16:32:14 +0000
Message-ID: <393771.patch.aa04b69c5644@nixpkgs.nixlore.dev>
In-Reply-To: <393771@nixpkgs.nixlore.dev>
References: <393771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393771/commits/aa04b69c5644f69be72ef3b15b3767065a943f9c
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Update https://gstreamer.freedesktop.org/releases/1.26/
- Format expression
- Use `finalAttrs` pattern
- Move `outputs` above `src` for consistency with other GStreamer packages
- Add `updateScript`

(cherry picked from commit 7d50fddc409bce88b98be98e369d31a33266b9e4)
---
 .../libraries/gstreamer/vaapi/default.nix     | 70 +++++++++++--------
 1 file changed, 39 insertions(+), 31 deletions(-)

diff --git a/pkgs/development/libraries/gstreamer/vaapi/default.nix b/pkgs/development/libraries/gstreamer/vaapi/default.nix
index 3f93a52671b8..eccbb415ee9d 100644
--- a/pkgs/development/libraries/gstreamer/vaapi/default.nix
+++ b/pkgs/development/libraries/gstreamer/vaapi/default.nix
@@ -1,42 +1,46 @@
-{ lib, stdenv
-, fetchurl
-, meson
-, ninja
-, pkg-config
-, gst-plugins-base
-, bzip2
-, libva
-, wayland
-, wayland-protocols
-, wayland-scanner
-, libdrm
-, udev
-, xorg
-, libGLU
-, libGL
-, gstreamer
-, gst-plugins-bad
-, nasm
-, libvpx
-, python3
-# Checks meson.is_cross_build(), so even canExecute isn't enough.
-, enableDocumentation ? stdenv.hostPlatform == stdenv.buildPlatform, hotdoc
+{
+  lib,
+  stdenv,
+  fetchurl,
+  meson,
+  ninja,
+  pkg-config,
+  gst-plugins-base,
+  bzip2,
+  libva,
+  wayland,
+  wayland-protocols,
+  wayland-scanner,
+  libdrm,
+  udev,
+  xorg,
+  libGLU,
+  libGL,
+  gstreamer,
+  gst-plugins-bad,
+  nasm,
+  libvpx,
+  python3,
+  # Checks meson.is_cross_build(), so even canExecute isn't enough.
+  enableDocumentation ? stdenv.hostPlatform == stdenv.buildPlatform,
+  hotdoc,
+  directoryListingUpdater,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "gstreamer-vaapi";
-  version = "1.24.10";
-
-  src = fetchurl {
-    url = "https://gstreamer.freedesktop.org/src/${pname}/${pname}-${version}.tar.xz";
-    hash = "sha256-IVk9veXGvNz+mRld7748P02gHLhfjsEKrpQ4h9Odikw=";
-  };
+  version = "1.26.0";
 
   outputs = [
     "out"
     "dev"
   ];
 
+  src = fetchurl {
+    url = "https://gstreamer.freedesktop.org/src/gstreamer-vaapi/gstreamer-vaapi-${finalAttrs.version}.tar.xz";
+    hash = "sha256-Vzkx1FX1qW9j23yNNdUTIrjSh4FujGp32Ez7ufoTUfE=";
+  };
+
   nativeBuildInputs = [
     meson
     ninja
@@ -82,6 +86,10 @@ stdenv.mkDerivation rec {
       scripts/extract-release-date-from-doap-file.py
   '';
 
+  passthru = {
+    updateScript = directoryListingUpdater { };
+  };
+
   meta = with lib; {
     description = "Set of VAAPI GStreamer Plug-ins";
     homepage = "https://gstreamer.freedesktop.org";
@@ -89,4 +97,4 @@ stdenv.mkDerivation rec {
     platforms = platforms.linux;
     maintainers = [ ];
   };
-}
+})
