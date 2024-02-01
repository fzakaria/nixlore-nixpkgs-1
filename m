From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gnome-network-displays:_0.90.5_=E2=86=92_0.92.1?=
Date: Thu, 01 Feb 2024 08:03:05 +0000
Message-ID: <285395.c1920721615@nixpkgs.nixlore.dev>
In-Reply-To: <285395@nixpkgs.nixlore.dev>
References: <285395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285395#issuecomment-1920721615
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey and thanks for the patch, I wanted to suggest some edits, and then I noticed you don't allow edits from maintainers? In any case, here's my version of this update that I wanted to push:
```patch
commit ed8e369fc3d7235a3c388fd55dbc7ea0a44da098
Author: Kevin Cox <kevincox@kevincox.ca>
Date:   Wed Jan 31 19:45:30 2024 -0500

    gnome-network-displays: 0.90.5 → 0.92.1

diff --git a/pkgs/applications/networking/gnome-network-displays/default.nix b/pkgs/applications/networking/gnome-network-displays/default.nix
index 392f98c4fb6c..1351c4d3f683 100644
--- a/pkgs/applications/networking/gnome-network-displays/default.nix
+++ b/pkgs/applications/networking/gnome-network-displays/default.nix
@@ -13,20 +13,26 @@
 # Not native
 , gst_all_1
 , gsettings-desktop-schemas
-, gtk3
+, gtk4
 , glib
 , networkmanager
 , libpulseaudio
 , pipewire
+, avahi
+, libsoup_3
+, protobufc
+, json-glib
+, libadwaita
+, libportal-gtk4
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gnome-network-displays";
-  version = "0.90.5";
+  version = "0.92.1";
 
   src = fetchurl {
     url = "mirror://gnome/sources/${finalAttrs.pname}/${lib.versions.majorMinor finalAttrs.version}/${finalAttrs.pname}-${finalAttrs.version}.tar.xz";
-    sha256 = "sha256-2SBVQK4fJeK8Y2UrrL0g5vQIerDdGE1nhFc6ke4oIpI=";
+    sha256 = "sha256-aoH9SpD7AfM6c6moMCCuQ1igkcrKgqAf1iLlpuXtaic=";
   };
 
   nativeBuildInputs = [
@@ -41,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    gtk3
+    gtk4
     glib
     gsettings-desktop-schemas
     gst_all_1.gstreamer
@@ -54,8 +60,25 @@ stdenv.mkDerivation (finalAttrs: {
     pipewire
     networkmanager
     libpulseaudio
+    avahi
+    libsoup_3
+    protobufc
+    json-glib
+    libadwaita
+    libportal-gtk4
   ];
 
+  /* Without this flag, we get this include error:
+
+/nix/store/...-gst-rtsp-server-1.22.8-dev/include/gstreamer-1.0/gst/rtsp-server/rtsp-media-factory.h:21:10: fatal error: gst/rtsp/gstrtspurl.h: No such file or directory
+   21 | #include <gst/rtsp/gstrtspurl.h>
+
+  Hence, this is not necessarily an upstream issue, but could be something
+  wrong with how our gst_all_1 depend on each other.
+
+  */
+  CFLAGS = "-I${gst_all_1.gst-plugins-base.dev}/include/gstreamer-1.0";
+
   preConfigure = ''
     patchShebangs ./build-aux/meson/postinstall.py
   '';
```
It is a bit cleaner - less lines changed, and the comment is important IMO.
