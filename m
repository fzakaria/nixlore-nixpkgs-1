From: =?utf-8?q?Marcell_T=C3=B3th?= <elfenermarcell@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kuro: use 512x512 icon, resolves #354644
Date: Thu, 20 Feb 2025 18:22:49 +0000
Message-ID: <383719.patch.b18dade7fcdf@nixpkgs.nixlore.dev>
In-Reply-To: <383719@nixpkgs.nixlore.dev>
References: <383719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383719/commits/b18dade7fcdfe893f143c4d65d4d4171a6e28e68
X-GitHub-Login: elfenermarcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hicolor icon theme doesn't support bigger than 512x512 icons, so convert the original 1024x1024 one.
---
 pkgs/by-name/ku/kuro/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ku/kuro/package.nix b/pkgs/by-name/ku/kuro/package.nix
index a093803fecdc..5fb26933e51e 100644
--- a/pkgs/by-name/ku/kuro/package.nix
+++ b/pkgs/by-name/ku/kuro/package.nix
@@ -10,6 +10,7 @@
   makeDesktopItem,
   copyDesktopItems,
   electron,
+  imagemagick,
 }:
 
 stdenv.mkDerivation rec {
@@ -36,6 +37,7 @@ stdenv.mkDerivation rec {
     nodejs
     makeWrapper
     copyDesktopItems
+    imagemagick
   ];
 
   yarnBuildScript = "electron-builder";
@@ -53,7 +55,8 @@ stdenv.mkDerivation rec {
     cp -r ./dist/*-unpacked/{locales,resources{,.pak}} "$out/share/lib/kuro"
 
     # icons
-    install -Dm644 ./static/Icon.png $out/share/icons/hicolor/1024x1024/apps/kuro.png
+    magick static/Icon.png -resize 512x512 kuro.png # original icon is 1024x1024, which isn't supported by hicolor
+    install -Dm444 kuro.png $out/share/icons/hicolor/512x512/apps/kuro.png
 
     # executable wrapper
     makeWrapper '${electron}/bin/electron' "$out/bin/kuro" \
