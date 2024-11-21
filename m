From: "Yaroslav Chvanov" <yaroslav.chvanov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] strawberry: 1.1.3 -> 1.2.2
Date: Thu, 21 Nov 2024 23:43:04 +0000
Message-ID: <358024.patch.10ce0b2de853@nixpkgs.nixlore.dev>
In-Reply-To: <358024@nixpkgs.nixlore.dev>
References: <358024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358024/commits/10ce0b2de85389ae66966eb2f947b94c23feb683
X-GitHub-Login: staticssleever668
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

VLC backend and Qt 5 build are no longer supported. protobuf is no
longer required. Use packaged kdsingleapplication instead of building it
from submodule.
---
 .../applications/audio/strawberry/default.nix | 40 +++++++------------
 1 file changed, 15 insertions(+), 25 deletions(-)

diff --git a/pkgs/applications/audio/strawberry/default.nix b/pkgs/applications/audio/strawberry/default.nix
index 3e30c90b755c..94072c6ae69a 100644
--- a/pkgs/applications/audio/strawberry/default.nix
+++ b/pkgs/applications/audio/strawberry/default.nix
@@ -8,6 +8,7 @@
   glib-networking,
   gnutls,
   gst_all_1,
+  kdsingleapplication,
   lib,
   libXdmcp,
   libcdio,
@@ -20,39 +21,33 @@
   libselinux,
   libsepol,
   libtasn1,
-  libvlc,
   ninja,
   nix-update-script,
   p11-kit,
   pcre,
   pkg-config,
-  protobuf,
   qtbase,
   qttools,
-  qtx11extras ? null, # doesn't exist in qt6
   sqlite,
   stdenv,
   taglib,
   util-linux,
-  withGstreamer ? true,
-  withVlc ? true,
   wrapQtAppsHook,
 }:
 
 let
-  inherit (lib) optionals optionalString;
+  inherit (lib) optionals;
 
 in
 stdenv.mkDerivation rec {
   pname = "strawberry";
-  version = "1.1.3";
+  version = "1.2.2";
 
   src = fetchFromGitHub {
     owner = "jonaski";
     repo = pname;
     rev = version;
-    hash = "sha256-yca1BJWhSUVamqSKfvEzU3xbzdR+kwfSs0pyS08oUR0=";
-    fetchSubmodules = true;
+    hash = "sha256-X752GsP2b7rumQHzw52zI7PeE8tdM9Scgl3nHVcpO/s=";
   };
 
   # the big strawberry shown in the context menu is *very* much in your face, so use the grey version instead
@@ -68,6 +63,7 @@ stdenv.mkDerivation rec {
       chromaprint
       fftw
       gnutls
+      kdsingleapplication
       libXdmcp
       libcdio
       libebur128
@@ -76,9 +72,7 @@ stdenv.mkDerivation rec {
       libpthreadstubs
       libtasn1
       pcre
-      protobuf
       qtbase
-      qtx11extras
       sqlite
       taglib
     ]
@@ -89,19 +83,15 @@ stdenv.mkDerivation rec {
       libsepol
       p11-kit
     ]
-    ++ optionals withGstreamer (
-      with gst_all_1;
-      [
-        glib-networking
-        gst-libav
-        gst-plugins-bad
-        gst-plugins-base
-        gst-plugins-good
-        gst-plugins-ugly
-        gstreamer
-      ]
-    )
-    ++ optionals withVlc [ libvlc ];
+    ++ (with gst_all_1; [
+      glib-networking
+      gst-libav
+      gst-plugins-bad
+      gst-plugins-base
+      gst-plugins-good
+      gst-plugins-ugly
+      gstreamer
+    ]);
 
   nativeBuildInputs =
     [
@@ -115,7 +105,7 @@ stdenv.mkDerivation rec {
       util-linux
     ];
 
-  postInstall = optionalString withGstreamer ''
+  postInstall = ''
     qtWrapperArgs+=(
       --prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0"
       --prefix GIO_EXTRA_MODULES : "${glib-networking.out}/lib/gio/modules"
