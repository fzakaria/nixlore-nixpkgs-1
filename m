From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ladybird: don't use `with qt6Packages;`
Date: Mon, 03 Feb 2025 20:17:28 +0000
Message-ID: <379176.patch.c3df4c92ef45@nixpkgs.nixlore.dev>
In-Reply-To: <379176@nixpkgs.nixlore.dev>
References: <379176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379176/commits/c3df4c92ef459dea4e20a0d64acfd8578c351a71
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/ladybird/package.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/la/ladybird/package.nix b/pkgs/by-name/la/ladybird/package.nix
index cc0f11400463..68449c4518b4 100644
--- a/pkgs/by-name/la/ladybird/package.nix
+++ b/pkgs/by-name/la/ladybird/package.nix
@@ -96,16 +96,15 @@ stdenv.mkDerivation (finalAttrs: {
     chmod +w build/Caches/AdobeICCProfiles
   '';
 
-  nativeBuildInputs = with qt6Packages; [
+  nativeBuildInputs = [
     cmake
     ninja
     pkg-config
     python3
-    wrapQtAppsHook
+    qt6Packages.wrapQtAppsHook
   ];
 
   buildInputs =
-    with qt6Packages;
     [
       curl
       ffmpeg
@@ -116,8 +115,8 @@ stdenv.mkDerivation (finalAttrs: {
       libwebp
       libxcrypt
       openssl
-      qtbase
-      qtmultimedia
+      qt6Packages.qtbase
+      qt6Packages.qtmultimedia
       simdutf
       (skia.overrideAttrs (prev: {
         gnFlags = prev.gnFlags ++ [
@@ -131,7 +130,7 @@ stdenv.mkDerivation (finalAttrs: {
     ]
     ++ lib.optional stdenv.hostPlatform.isLinux [
       libpulseaudio.dev
-      qtwayland
+      qt6Packages.qtwayland
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       apple-sdk_14
