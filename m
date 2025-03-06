From: "Stu Small" <stuart.alan.small@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add option for using AMF with handbrake
Date: Thu, 06 Mar 2025 17:04:32 +0000
Message-ID: <387650.patch.c55044c5e0a2@nixpkgs.nixlore.dev>
In-Reply-To: <387650@nixpkgs.nixlore.dev>
References: <387650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387650/commits/c55044c5e0a27eeb0776c89d34128cf3a4503232
X-GitHub-Login: stusmall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows accelerated encoding with AMD graphics cards.  This feature
relies on a proprietary SDK so is disabled by default.
---
 pkgs/by-name/ha/handbrake/package.nix | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ha/handbrake/package.nix b/pkgs/by-name/ha/handbrake/package.nix
index 46153f48d145..5da39aa2434a 100644
--- a/pkgs/by-name/ha/handbrake/package.nix
+++ b/pkgs/by-name/ha/handbrake/package.nix
@@ -27,6 +27,8 @@
   writeText,
   # Processing, video codecs, containers
   ffmpeg_7-full,
+  amf,
+  amf-headers,
   nv-codec-headers,
   libogg,
   x264,
@@ -81,6 +83,8 @@
   udev,
   libgudev,
   hicolor-icon-theme,
+  # Use AMD's advanced media framework.  This is a proprietary framework so disabled by default.
+  useAmf ? false,
   # FDK
   useFdk ? false,
   fdk_aac,
@@ -295,6 +299,10 @@ let
         udev
       ]
       ++ optional useFdk fdk_aac
+      ++ optional useAmf [
+        amf
+        amf-headers
+      ]
       ++ optionals stdenv.hostPlatform.isDarwin [
         AudioToolbox
         Foundation
@@ -310,6 +318,7 @@ let
         "--disable-df-fetch"
         "--disable-df-verify"
       ]
+      ++ optional useAmf "--enable-vce"
       ++ optional (!useGtk) "--disable-gtk"
       ++ optional useFdk "--enable-fdk-aac"
       ++ optional stdenv.hostPlatform.isDarwin "--disable-xcode"
@@ -326,6 +335,11 @@ let
 
     makeFlags = [ "--directory=build" ];
 
+    postFixup = optional useAmf ''
+      patchelf $out/bin/.HandBrakeCLI-wrapped --add-rpath ${lib.getLib amf}/lib/
+      patchelf $out/bin/.ghb-wrapped --add-rpath ${lib.getLib amf}/lib/
+    '';
+
     passthru = {
       # for convenience
       inherit ffmpeg-hb x265-hb;
@@ -364,7 +378,7 @@ let
         CLI - `HandbrakeCLI`
         GTK GUI - `ghb`
       '';
-      license = lib.licenses.gpl2Only;
+      license = [ lib.licenses.gpl2Only ] ++ optional useAmf lib.licenses.unfree;
       maintainers = with lib.maintainers; [
         Anton-Latukha
         wmertens
