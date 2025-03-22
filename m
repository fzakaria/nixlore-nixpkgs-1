From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] guvcview: cleanup superfluous code
Date: Sat, 22 Mar 2025 21:40:13 +0000
Message-ID: <392207.patch.8c6769c73c34@nixpkgs.nixlore.dev>
In-Reply-To: <392207@nixpkgs.nixlore.dev>
References: <392207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392207/commits/8c6769c73c34d65c651bff2e1104f98f1d9a3138
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/guvcview/default.nix | 21 ++++++++++-----------
 1 file changed, 10 insertions(+), 11 deletions(-)

diff --git a/pkgs/os-specific/linux/guvcview/default.nix b/pkgs/os-specific/linux/guvcview/default.nix
index 48282fee1183..0bf66462f9d6 100644
--- a/pkgs/os-specific/linux/guvcview/default.nix
+++ b/pkgs/os-specific/linux/guvcview/default.nix
@@ -16,18 +16,16 @@
   libpng,
   sfml_2,
   pulseaudioSupport ? config.pulseaudio or stdenv.hostPlatform.isLinux,
-  libpulseaudio ? null,
+  libpulseaudio,
   useQt ? false,
   qtbase ? null,
   wrapQtAppsHook ? null,
   # can be turned off if used as a library
   useGtk ? true,
-  gtk3 ? null,
+  gtk3,
   wrapGAppsHook3 ? null,
 }:
 
-assert pulseaudioSupport -> libpulseaudio != null;
-
 stdenv.mkDerivation (finalAttrs: {
   version = "2.1.0";
   pname = "guvcview";
@@ -42,8 +40,8 @@ stdenv.mkDerivation (finalAttrs: {
       intltool
       pkg-config
     ]
-    ++ lib.optionals (useGtk) [ wrapGAppsHook3 ]
-    ++ lib.optionals (useQt) [ wrapQtAppsHook ];
+    ++ lib.optionals useGtk [ wrapGAppsHook3 ]
+    ++ lib.optionals useQt [ wrapQtAppsHook ];
 
   buildInputs =
     [
@@ -58,17 +56,18 @@ stdenv.mkDerivation (finalAttrs: {
       libpng
       sfml_2
     ]
-    ++ lib.optionals (pulseaudioSupport) [ libpulseaudio ]
-    ++ lib.optionals (useGtk) [ gtk3 ]
-    ++ lib.optionals (useQt) [
+    ++ lib.optionals pulseaudioSupport [ libpulseaudio ]
+    ++ lib.optionals useGtk [ gtk3 ]
+    ++ lib.optionals useQt [
       qtbase
     ];
+
   configureFlags =
     [
       "--enable-sfml"
     ]
-    ++ lib.optionals (useGtk) [ "--enable-gtk3" ]
-    ++ lib.optionals (useQt) [ "--enable-qt5" ];
+    ++ lib.optionals useGtk [ "--enable-gtk3" ]
+    ++ lib.optionals useQt [ "--enable-qt5" ];
 
   meta = {
     description = "Simple interface for devices supported by the linux UVC driver";
