From: "Zitrone" <nix@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/40] classicube: lowercase pname & finalAttrs
Date: Wed, 12 Jun 2024 04:43:17 +0000
Message-ID: <319219.patch.5fea4e87f567@nixpkgs.nixlore.dev>
In-Reply-To: <319219@nixpkgs.nixlore.dev>
References: <319219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319219/commits/5fea4e87f5672e0516c48bb2e770c3d037fdf489
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/classicube/default.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/games/classicube/default.nix b/pkgs/games/classicube/default.nix
index d0c7fd79475a..845cc61c9381 100644
--- a/pkgs/games/classicube/default.nix
+++ b/pkgs/games/classicube/default.nix
@@ -13,14 +13,14 @@
 , liberation_ttf
 }:
 
-stdenv.mkDerivation rec {
-  pname = "ClassiCube";
+stdenv.mkDerivation (finalAttrs: {
+  pname = "classicube";
   version = "1.3.6";
 
   src = fetchFromGitHub {
     owner = "UnknownShadow200";
     repo = "ClassiCube";
-    rev = version;
+    rev = finalAttrs.version;
     sha256 = "sha256-7VPn5YXNoAR3ftYMDQuQRqeMCrbyB56ir1sQWBiPWAI=";
   };
 
@@ -28,8 +28,8 @@ stdenv.mkDerivation rec {
 
   desktopItems = [
     (makeDesktopItem {
-      name = pname;
-      desktopName = pname;
+      name = finalAttrs.pname;
+      desktopName = finalAttrs.pname;
       genericName = "Sandbox Block Game";
       exec = "ClassiCube";
       icon = "CCicon";
@@ -61,7 +61,7 @@ stdenv.mkDerivation rec {
     # This changes the hardcoded location
     # to the path of liberation_ttf instead
     substituteInPlace src/Platform_Posix.c \
-      --replace '%NIXPKGS_FONT_PATH%' "${font_path}"
+      --replace '%NIXPKGS_FONT_PATH%' "${finalAttrs.font_path}"
     # ClassiCube's Makefile hardcodes JOBS=1 for some reason,
     # even though it works perfectly well multi-threaded.
     substituteInPlace Makefile \
@@ -99,4 +99,4 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ _360ied ];
     mainProgram = "ClassiCube";
   };
-}
+})
