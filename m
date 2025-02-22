From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libjpeg: refactor
Date: Sat, 22 Feb 2025 12:25:38 +0000
Message-ID: <384224.patch.12a5caba49db@nixpkgs.nixlore.dev>
In-Reply-To: <384224@nixpkgs.nixlore.dev>
References: <384224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384224/commits/12a5caba49dbfe4b734f6c5172e791b861d2ed61
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libjpeg_turbo/package.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/li/libjpeg_turbo/package.nix b/pkgs/by-name/li/libjpeg_turbo/package.nix
index 26baf7f7ed5c..ad1a48a9e0b0 100644
--- a/pkgs/by-name/li/libjpeg_turbo/package.nix
+++ b/pkgs/by-name/li/libjpeg_turbo/package.nix
@@ -14,7 +14,6 @@
   # for passthru.tests
   dvgrab,
   epeg,
-  freeimage,
   gd,
   graphicsmagick,
   imagemagick,
@@ -31,14 +30,13 @@
 assert !(enableJpeg7 && enableJpeg8); # pick only one or none, not both
 
 stdenv.mkDerivation (finalAttrs: {
-
   pname = "libjpeg-turbo";
   version = "3.0.4";
 
   src = fetchFromGitHub {
     owner = "libjpeg-turbo";
     repo = "libjpeg-turbo";
-    rev = finalAttrs.version;
+    tag = finalAttrs.version;
     hash = "sha256-ZNqhOfZtWcMv10VWIUxn7MSy4KhW/jBrgC1tUFKczqs=";
   };
 
@@ -117,18 +115,18 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
-  meta = with lib; {
+  meta = {
     homepage = "https://libjpeg-turbo.org/";
     description = "Faster (using SIMD) libjpeg implementation";
-    license = licenses.ijg; # and some parts under other BSD-style licenses
+    license = lib.licenses.ijg; # and some parts under other BSD-style licenses
     pkgConfigModules = [
       "libjpeg"
       "libturbojpeg"
     ];
-    maintainers = with maintainers; [
+    maintainers = with lib.maintainers; [
       vcunat
       kamadorueda
     ];
-    platforms = platforms.all;
+    platforms = lib.platforms.all;
   };
 })
