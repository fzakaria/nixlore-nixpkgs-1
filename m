From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] bruno: patch out giflib depdendency
Date: Sun, 11 Aug 2024 23:20:04 +0000
Message-ID: <334010.patch.d78b83fea3db@nixpkgs.nixlore.dev>
In-Reply-To: <334010@nixpkgs.nixlore.dev>
References: <334010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334010/commits/d78b83fea3db142a6f14d96dcf53df6dbcfdac14
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 15f77eef991eb872a8480346f3e010b7fac6a07f)
---
 pkgs/by-name/br/bruno/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/br/bruno/package.nix b/pkgs/by-name/br/bruno/package.nix
index e3755a62d28e..388862e7ec0a 100644
--- a/pkgs/by-name/br/bruno/package.nix
+++ b/pkgs/by-name/br/bruno/package.nix
@@ -8,7 +8,6 @@
   writeShellScriptBin,
   makeWrapper,
   copyDesktopItems,
-  giflib,
   makeDesktopItem,
   pkg-config,
   pixman,
@@ -61,7 +60,6 @@ buildNpmPackage' rec {
     ]
     ++ lib.optionals stdenv.isDarwin [
       darwin.apple_sdk_11_0.frameworks.CoreText
-      giflib
     ];
 
   desktopItems = [
@@ -83,6 +81,14 @@ buildNpmPackage' rec {
 
   ELECTRON_SKIP_BINARY_DOWNLOAD = 1;
 
+  # remove giflib dependency
+  npmRebuildFlags = [ "--ignore-scripts" ];
+  preBuild = ''
+    substituteInPlace node_modules/canvas/binding.gyp \
+      --replace-fail "'with_gif%': '<!(node ./util/has_lib.js gif)'" "'with_gif%': 'false'"
+    npm rebuild
+  '';
+
   dontNpmBuild = true;
   postBuild = ''
     npm run build --workspace=packages/bruno-common
