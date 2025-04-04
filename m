From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] gst_all_1.gst-plugins-good: Add passthru.tests
Date: Fri, 04 Apr 2025 10:01:53 +0000
Message-ID: <395981.patch.ee3806f54c11@nixpkgs.nixlore.dev>
In-Reply-To: <395981@nixpkgs.nixlore.dev>
References: <395981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395981/commits/ee3806f54c1102a2d93d7fbdcdbe442f1386edaa
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Check that supported overrides build.

Also fix build with Qt6.
---
 .../libraries/gstreamer/good/default.nix      | 32 ++++++++++++++++---
 1 file changed, 28 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/gstreamer/good/default.nix b/pkgs/development/libraries/gstreamer/good/default.nix
index 6304f17e2116..c643aed4e2d9 100644
--- a/pkgs/development/libraries/gstreamer/good/default.nix
+++ b/pkgs/development/libraries/gstreamer/good/default.nix
@@ -60,12 +60,17 @@
   # Checks meson.is_cross_build(), so even canExecute isn't enough.
   enableDocumentation ? stdenv.hostPlatform == stdenv.buildPlatform,
   hotdoc,
+  gst-plugins-good,
   directoryListingUpdater,
 }:
 
-# MMAL is not supported on aarch64, see:
-# https://github.com/raspberrypi/userland/issues/688
-assert raspiCameraSupport -> (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch32);
+let
+  # MMAL is not supported on aarch64, see:
+  # https://github.com/raspberrypi/userland/issues/688
+  hostSupportsRaspiCamera = stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch32;
+in
+
+assert raspiCameraSupport -> hostSupportsRaspiCamera;
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gst-plugins-good";
@@ -250,7 +255,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     patchShebangs \
-      scripts/extract-release-date-from-doap-file.py
+      scripts/extract-release-date-from-doap-file.py \
+      ext/qt6/qsb-wrapper.py
   '';
 
   env = {
@@ -267,6 +273,24 @@ stdenv.mkDerivation (finalAttrs: {
   dontWrapQtApps = true;
 
   passthru = {
+    tests =
+      {
+        gtk = gst-plugins-good.override {
+          gtkSupport = true;
+        };
+        qt5 = gst-plugins-good.override {
+          qt5Support = true;
+        };
+        qt6 = gst-plugins-good.override {
+          qt6Support = true;
+        };
+      }
+      // lib.optionalAttrs hostSupportsRaspiCamera {
+        raspiCamera = gst-plugins-good.override {
+          raspiCameraSupport = true;
+        };
+      };
+
     updateScript = directoryListingUpdater { };
   };
 
