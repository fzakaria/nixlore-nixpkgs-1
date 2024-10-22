From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove erictapen from packages that I don't really maintain anymore
Date: Tue, 22 Oct 2024 10:35:08 +0000
Message-ID: <350453.patch.b12bcabd244f@nixpkgs.nixlore.dev>
In-Reply-To: <350453@nixpkgs.nixlore.dev>
References: <350453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350453/commits/b12bcabd244ff468d7f5ecf4aec4af28e9c7098d
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/smokeping.nix    | 5 +----
 nixos/modules/services/security/kanidm.nix         | 1 -
 nixos/tests/kanidm.nix                             | 2 +-
 pkgs/applications/graphics/ImageMagick/default.nix | 2 +-
 pkgs/applications/video/mapmap/default.nix         | 2 +-
 pkgs/by-name/ka/kanidm/package.nix                 | 2 +-
 pkgs/development/libraries/libexif/default.nix     | 2 +-
 pkgs/games/factorio/default.nix                    | 2 +-
 pkgs/tools/networking/smokeping/default.nix        | 2 +-
 9 files changed, 8 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/services/networking/smokeping.nix b/nixos/modules/services/networking/smokeping.nix
index d9c314f5ec64..f96853939bd2 100644
--- a/nixos/modules/services/networking/smokeping.nix
+++ b/nixos/modules/services/networking/smokeping.nix
@@ -375,8 +375,5 @@ in
     };
   };
 
-  meta.maintainers = with lib.maintainers; [
-    erictapen
-    nh2
-  ];
+  meta.maintainers = with lib.maintainers; [ nh2 ];
 }
diff --git a/nixos/modules/services/security/kanidm.nix b/nixos/modules/services/security/kanidm.nix
index cf2fffac3f5d..845a6703dcfb 100644
--- a/nixos/modules/services/security/kanidm.nix
+++ b/nixos/modules/services/security/kanidm.nix
@@ -979,7 +979,6 @@ in
   };
 
   meta.maintainers = with lib.maintainers; [
-    erictapen
     Flakebi
     oddlama
   ];
diff --git a/nixos/tests/kanidm.nix b/nixos/tests/kanidm.nix
index 7e2fce20857a..5cb298fe9243 100644
--- a/nixos/tests/kanidm.nix
+++ b/nixos/tests/kanidm.nix
@@ -16,7 +16,7 @@ import ./make-test-python.nix ({ pkgs, ... }:
   in
   {
     name = "kanidm";
-    meta.maintainers = with pkgs.lib.maintainers; [ erictapen Flakebi oddlama ];
+    meta.maintainers = with pkgs.lib.maintainers; [ Flakebi oddlama ];
 
     nodes.server = { pkgs, ... }: {
       services.kanidm = {
diff --git a/pkgs/applications/graphics/ImageMagick/default.nix b/pkgs/applications/graphics/ImageMagick/default.nix
index 8625f305689e..aa613ef09ae9 100644
--- a/pkgs/applications/graphics/ImageMagick/default.nix
+++ b/pkgs/applications/graphics/ImageMagick/default.nix
@@ -146,7 +146,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Software suite to create, edit, compose, or convert bitmap images";
     pkgConfigModules = [ "ImageMagick" "MagickWand" ];
     platforms = platforms.linux ++ platforms.darwin;
-    maintainers = with maintainers; [ erictapen dotlambda rhendric ];
+    maintainers = with maintainers; [ dotlambda rhendric ];
     license = licenses.asl20;
     mainProgram = "magick";
   };
diff --git a/pkgs/applications/video/mapmap/default.nix b/pkgs/applications/video/mapmap/default.nix
index 39904f829159..66e670d05343 100644
--- a/pkgs/applications/video/mapmap/default.nix
+++ b/pkgs/applications/video/mapmap/default.nix
@@ -71,7 +71,7 @@ mkDerivation rec {
     description = "Open source video mapping software";
     homepage = "https://github.com/mapmapteam/mapmap";
     license = licenses.gpl3;
-    maintainers = [ maintainers.erictapen ];
+    maintainers = [ ];
     platforms = platforms.linux;
     mainProgram = "mapmap";
   };
diff --git a/pkgs/by-name/ka/kanidm/package.nix b/pkgs/by-name/ka/kanidm/package.nix
index cfa9e43ba7ff..c2972b0778ed 100644
--- a/pkgs/by-name/ka/kanidm/package.nix
+++ b/pkgs/by-name/ka/kanidm/package.nix
@@ -131,6 +131,6 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/kanidm/kanidm";
     license = licenses.mpl20;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ adamcstephens erictapen Flakebi ];
+    maintainers = with maintainers; [ adamcstephens Flakebi ];
   };
 }
diff --git a/pkgs/development/libraries/libexif/default.nix b/pkgs/development/libraries/libexif/default.nix
index 8b9e889d3e2b..4130c54eba3d 100644
--- a/pkgs/development/libraries/libexif/default.nix
+++ b/pkgs/development/libraries/libexif/default.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
     description = "Library to read and manipulate EXIF data in digital photographs";
     license = licenses.lgpl21;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ erictapen ];
+    maintainers = [ ];
   };
 
 }
diff --git a/pkgs/games/factorio/default.nix b/pkgs/games/factorio/default.nix
index 4775ba5b1635..8dd35b1e4b63 100644
--- a/pkgs/games/factorio/default.nix
+++ b/pkgs/games/factorio/default.nix
@@ -198,7 +198,7 @@ let
       homepage = "https://www.factorio.com/";
       sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
       license = lib.licenses.unfree;
-      maintainers = with lib.maintainers; [ Baughn elitak erictapen priegger lukegb ];
+      maintainers = with lib.maintainers; [ Baughn elitak priegger lukegb ];
       platforms = [ "x86_64-linux" ];
       mainProgram = "factorio";
     };
diff --git a/pkgs/tools/networking/smokeping/default.nix b/pkgs/tools/networking/smokeping/default.nix
index 29996a1c7243..bfae54dc3522 100644
--- a/pkgs/tools/networking/smokeping/default.nix
+++ b/pkgs/tools/networking/smokeping/default.nix
@@ -32,6 +32,6 @@ stdenv.mkDerivation rec {
     homepage = "https://oss.oetiker.ch/smokeping";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.all;
-    maintainers = [ lib.maintainers.erictapen ];
+    maintainers = [ ];
   };
 }
