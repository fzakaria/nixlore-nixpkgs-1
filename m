From: "jdev082" <jdev082@jdev.eu.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] catalyst-browser 3.9.4 -> 3.9.5
Date: Tue, 17 Dec 2024 01:51:42 +0000
Message-ID: <365758.patch.2cc10741b1a9@nixpkgs.nixlore.dev>
In-Reply-To: <365758@nixpkgs.nixlore.dev>
References: <365758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365758/commits/2cc10741b1a9c21d144b48722d6ff386dd548f58
X-GitHub-Login: jdev082
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: jdev082 <jdev082@jdev.eu.org>
---
 pkgs/by-name/ca/catalyst-browser/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/catalyst-browser/package.nix b/pkgs/by-name/ca/catalyst-browser/package.nix
index 7a8557b3758d..9769000f2fff 100644
--- a/pkgs/by-name/ca/catalyst-browser/package.nix
+++ b/pkgs/by-name/ca/catalyst-browser/package.nix
@@ -14,11 +14,12 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "catalyst-browser";
-  version = "3.9.4";
+  version = "3.9.5";
 
   src = fetchurl {
     url = "https://github.com/CatalystDevOrg/Catalyst/releases/download/v${version}/catalyst-${version}.AppImage";
-    hash = "sha256-6t1RAxmRc/1fAQT4Qnd42kh3cxgRZr74k8gwebTb0Ic=";
+    hash = "sha256-7lODV9qbl3gcJ5v/0EiJ2IgGCW7pY6RQFlMzClGt2DU=
+";
     name = "catalyst-${version}.AppImage";
   };
 
@@ -44,7 +45,7 @@ stdenv.mkDerivation rec {
     cp -a ${appimageContents}/locales $out/share/catalyst
     cp -a ${appimageContents}/catalyst.desktop $out/share/applications/catalyst.desktop
     mkdir -p $out/share/pixmaps
-    cp -r ${appimageContents}/usr/share/icons/hicolor/0x0/apps/catalyst.png $out/share/pixmaps/
+    cp -r ${appimageContents}/usr/share/icons/hicolor/1080x1080/apps/catalyst.png $out/share/pixmaps/
     asar extract ${appimageContents}/resources/app.asar resources/
     rm -rf resources/.github
     rm -rf resources/.vscode
