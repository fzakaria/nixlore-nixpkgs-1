From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] sauerbraten: 2020-12-27 -> 2020-12-29
Date: Wed, 11 Sep 2024 17:28:54 +0000
Message-ID: <341224.patch.04f2bef003cd@nixpkgs.nixlore.dev>
In-Reply-To: <341224@nixpkgs.nixlore.dev>
References: <341224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341224/commits/04f2bef003cd6d440cc233aa116fe3a2f1288735
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sauerbraten/package.nix | 21 +++++++++++++--------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/sa/sauerbraten/package.nix b/pkgs/by-name/sa/sauerbraten/package.nix
index f23b1a296846..2951641fbf5f 100644
--- a/pkgs/by-name/sa/sauerbraten/package.nix
+++ b/pkgs/by-name/sa/sauerbraten/package.nix
@@ -2,24 +2,29 @@
   lib,
   stdenv,
   fetchzip,
+
+  # nativeBuildInputs
+  makeWrapper,
+  copyDesktopItems,
+
+  # buildInputs
   SDL2,
   SDL2_image,
   SDL2_mixer,
   zlib,
-  makeWrapper,
-  copyDesktopItems,
+
   makeDesktopItem,
 }:
 
 stdenv.mkDerivation rec {
   pname = "sauerbraten";
-  version = "2020-12-27";
+  version = "2020-12-29";
 
   src = fetchzip {
     url = "mirror://sourceforge/sauerbraten/sauerbraten_${
       builtins.replaceStrings [ "-" ] [ "_" ] version
     }_linux.tar.bz2";
-    sha256 = "0llknzj23vx6f3y452by9c7wlhzclyq4bqi22qd52m3l916z2mn5";
+    hash = "sha256-os3SmonqHRw1+5dIRVt7EeXfnSq298GiyKpusS1K3rM=";
   };
 
   nativeBuildInputs = [
@@ -29,8 +34,8 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     SDL2
-    SDL2_mixer
     SDL2_image
+    SDL2_mixer
     zlib
   ];
 
@@ -71,10 +76,10 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Free multiplayer & singleplayer first person shooter, the successor of the Cube FPS";
     homepage = "http://sauerbraten.org";
-    maintainers = with maintainers; [
+    maintainers = with lib.maintainers; [
       raskin
       ajs124
     ];
@@ -84,6 +89,6 @@ stdenv.mkDerivation rec {
       # not setting platforms because it is 0.5+ GiB of game data
       [ ];
     license = "freeware"; # as an aggregate - data files have different licenses code is under zlib license
-    platforms = platforms.linux;
+    platforms = lib.platforms.linux;
   };
 }
