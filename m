From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_57/66]_gst=5Fall=5F1.gst-plugins-ugly:_1.24.10_=E2=86=92?= =?utf-8?q?_1.26.0?=
Date: Thu, 27 Mar 2025 16:32:11 +0000
Message-ID: <393771.patch.05e61c758e8e@nixpkgs.nixlore.dev>
In-Reply-To: <393771@nixpkgs.nixlore.dev>
References: <393771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393771/commits/05e61c758e8ee4988738da5f11060b4ded447801
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gst_all_1.gst-libav: 1.24.10 → 1.26.0

- Update https://gstreamer.freedesktop.org/releases/1.26/
- Format expression
- Use `finalAttrs` pattern
- Add `updateScript`

(cherry picked from commit dcf52bbf030ccb060630f41c1eac15462f7f4e63)
---
 .../libraries/gstreamer/ugly/default.nix      | 68 +++++++++++--------
 1 file changed, 39 insertions(+), 29 deletions(-)

diff --git a/pkgs/development/libraries/gstreamer/ugly/default.nix b/pkgs/development/libraries/gstreamer/ugly/default.nix
index 374500f9a708..7d0684dcdcfd 100644
--- a/pkgs/development/libraries/gstreamer/ugly/default.nix
+++ b/pkgs/development/libraries/gstreamer/ugly/default.nix
@@ -1,37 +1,43 @@
-{ stdenv
-, fetchurl
-, meson
-, ninja
-, pkg-config
-, python3
-, gst-plugins-base
-, orc
-, gettext
-, a52dec
-, libcdio
-, libdvdread
-, libmad
-, libmpeg2
-, x264
-, libintl
-, lib
-, IOKit
-, CoreFoundation
-, DiskArbitration
-, enableGplPlugins ? true
-# Checks meson.is_cross_build(), so even canExecute isn't enough.
-, enableDocumentation ? stdenv.hostPlatform == stdenv.buildPlatform, hotdoc
+{
+  stdenv,
+  fetchurl,
+  meson,
+  ninja,
+  pkg-config,
+  python3,
+  gst-plugins-base,
+  orc,
+  gettext,
+  a52dec,
+  libcdio,
+  libdvdread,
+  libmad,
+  libmpeg2,
+  x264,
+  libintl,
+  lib,
+  IOKit,
+  CoreFoundation,
+  DiskArbitration,
+  enableGplPlugins ? true,
+  # Checks meson.is_cross_build(), so even canExecute isn't enough.
+  enableDocumentation ? stdenv.hostPlatform == stdenv.buildPlatform,
+  hotdoc,
+  directoryListingUpdater,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "gst-plugins-ugly";
-  version = "1.24.10";
+  version = "1.26.0";
 
-  outputs = [ "out" "dev" ];
+  outputs = [
+    "out"
+    "dev"
+  ];
 
   src = fetchurl {
-    url = "https://gstreamer.freedesktop.org/src/${pname}/${pname}-${version}.tar.xz";
-    hash = "sha256-nfb9haclYkHvuyX4SzN1deOzRSZvXas4STceRpR3nxg=";
+    url = "https://gstreamer.freedesktop.org/src/gst-plugins-ugly/gst-plugins-ugly-${finalAttrs.version}.tar.xz";
+    hash = "sha256-qGtRyEVKgTEghIyANCHzJ9jAeqvK5GHgWXzEk5jA/N4=";
   };
 
   nativeBuildInputs = [
@@ -80,6 +86,10 @@ stdenv.mkDerivation rec {
       scripts/extract-release-date-from-doap-file.py
   '';
 
+  passthru = {
+    updateScript = directoryListingUpdater { };
+  };
+
   meta = with lib; {
     description = "Gstreamer Ugly Plugins";
     homepage = "https://gstreamer.freedesktop.org";
@@ -93,4 +103,4 @@ stdenv.mkDerivation rec {
     platforms = platforms.unix;
     maintainers = with maintainers; [ matthewbauer ];
   };
-}
+})
