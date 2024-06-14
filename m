From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bruno: patch out giflib depdendency
Date: Fri, 14 Jun 2024 07:46:30 +0000
Message-ID: <319759.patch.15f77eef991e@nixpkgs.nixlore.dev>
In-Reply-To: <319759@nixpkgs.nixlore.dev>
References: <319759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319759/commits/15f77eef991eb872a8480346f3e010b7fac6a07f
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/bruno/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/br/bruno/package.nix b/pkgs/by-name/br/bruno/package.nix
index a50e3f85bfb7..1a2817a16d9b 100644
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
