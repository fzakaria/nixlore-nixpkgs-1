From: "Ludovico Piero" <lewdovico@gnuweeb.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ytmdesktop: 2.0.6 -> 2.0.7
Date: Tue, 18 Feb 2025 21:10:47 +0000
Message-ID: <383177.patch.d68c3095d2d6@nixpkgs.nixlore.dev>
In-Reply-To: <383177@nixpkgs.nixlore.dev>
References: <383177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383177/commits/d68c3095d2d666f35654b332650cd10c6dff8dfb
X-GitHub-Login: LudovicoPiero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: github.com/ytmdesktop/ytmdesktop/releases/tag/v2.0.7
Closes #383172

Signed-off-by: Ludovico Piero <lewdovico@gnuweeb.org>
---
 pkgs/by-name/yt/ytmdesktop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/yt/ytmdesktop/package.nix b/pkgs/by-name/yt/ytmdesktop/package.nix
index b1df83104aa2..d5e537c4d43d 100644
--- a/pkgs/by-name/yt/ytmdesktop/package.nix
+++ b/pkgs/by-name/yt/ytmdesktop/package.nix
@@ -12,7 +12,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "ytmdesktop";
-  version = "2.0.6";
+  version = "2.0.7";
 
   desktopItems = [
     (makeDesktopItem {
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://github.com/ytmdesktop/ytmdesktop/releases/download/v${finalAttrs.version}/youtube-music-desktop-app_${finalAttrs.version}_amd64.deb";
-    hash = "sha256-uLTnVA9ooGlbtmUGoYtrT9IlOhTAJpEXMr1GSs3ae/8=";
+    hash = "sha256-bdP6vIAUoFYLvEvxtG69tBuL94EQQVwNyeuQibRMMbk=";
   };
 
   unpackPhase = ''
@@ -58,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
     asar extract resources/app.asar patched-asar
 
     # workaround for https://github.com/electron/electron/issues/31121
-    substituteInPlace patched-asar/.webpack/main/index.js \
+    substituteInPlace patched-asar/.vite/main/index.js \
       --replace-fail "process.resourcesPath" "'$out/lib/resources'"
 
     asar pack patched-asar resources/app.asar
