From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libjpeg: add update script
Date: Sat, 22 Feb 2025 12:25:39 +0000
Message-ID: <384224.patch.b914dfff908e@nixpkgs.nixlore.dev>
In-Reply-To: <384224@nixpkgs.nixlore.dev>
References: <384224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384224/commits/b914dfff908efb1e48cb70a71fb945fdf4913d88
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libjpeg_turbo/package.nix | 36 +++++++++++++----------
 1 file changed, 20 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/li/libjpeg_turbo/package.nix b/pkgs/by-name/li/libjpeg_turbo/package.nix
index ad1a48a9e0b0..f78d2a3a9a70 100644
--- a/pkgs/by-name/li/libjpeg_turbo/package.nix
+++ b/pkgs/by-name/li/libjpeg_turbo/package.nix
@@ -25,6 +25,7 @@
   python3,
   vips,
   testers,
+  nix-update-script,
 }:
 
 assert !(enableJpeg7 && enableJpeg8); # pick only one or none, not both
@@ -97,22 +98,25 @@ stdenv.mkDerivation (finalAttrs: {
   doInstallCheck = true;
   installCheckTarget = "test";
 
-  passthru.tests = {
-    inherit
-      dvgrab
-      epeg
-      gd
-      graphicsmagick
-      imagemagick
-      imlib2
-      jhead
-      libjxl
-      mjpegtools
-      opencv
-      vips
-      ;
-    inherit (python3.pkgs) pillow imread pyturbojpeg;
-    pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+  passthru = {
+    updateScript = nix-update-script { };
+    tests = {
+      inherit
+        dvgrab
+        epeg
+        gd
+        graphicsmagick
+        imagemagick
+        imlib2
+        jhead
+        libjxl
+        mjpegtools
+        opencv
+        vips
+        ;
+      inherit (python3.pkgs) pillow imread pyturbojpeg;
+      pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+    };
   };
 
   meta = {
