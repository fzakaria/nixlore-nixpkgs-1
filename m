From: =?utf-8?q?Paw_M=C3=B8ller?= <pawsen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] Update pkgs/by-name/ur/urh/package.nix
Date: Thu, 21 Nov 2024 16:16:19 +0000
Message-ID: <357930.patch.9521b7f6b72a@nixpkgs.nixlore.dev>
In-Reply-To: <357930@nixpkgs.nixlore.dev>
References: <357930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357930/commits/9521b7f6b72aa9e20dd29cf8dd1616a2b3fc574b
X-GitHub-Login: pawsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
---
 pkgs/by-name/ur/urh/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/ur/urh/package.nix b/pkgs/by-name/ur/urh/package.nix
index 5e0c626dda5a..435071a78c87 100644
--- a/pkgs/by-name/ur/urh/package.nix
+++ b/pkgs/by-name/ur/urh/package.nix
@@ -55,9 +55,7 @@ python3Packages.buildPythonApplication rec {
   ];
 
   postInstall = ''
-    mkdir -p $out/share/icons/hicolor/{48x48,128x128}/apps
-    convert $src/data/icons/appicon.png -resize 48x48 $out/share/icons/hicolor/48x48/apps/urh.png
-    convert $src/data/icons/appicon.png -resize 128x128 $out/share/icons/hicolor/128x128/apps/urh.png
+    install -Dm644 data/icons/appicon.png $out/share/pixmaps/urh.png
   '';
 
   meta = with lib; {
