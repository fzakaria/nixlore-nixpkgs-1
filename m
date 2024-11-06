From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] bruno: add back giflib removal patch
Date: Wed, 06 Nov 2024 23:25:55 +0000
Message-ID: <354103.patch.cc0b65fb0495@nixpkgs.nixlore.dev>
In-Reply-To: <354103@nixpkgs.nixlore.dev>
References: <354103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354103/commits/cc0b65fb0495a005880312ddb901da8621b1aec4
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/bruno/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/br/bruno/package.nix b/pkgs/by-name/br/bruno/package.nix
index 4ec73a84b490..623998e9fd61 100644
--- a/pkgs/by-name/br/bruno/package.nix
+++ b/pkgs/by-name/br/bruno/package.nix
@@ -78,6 +78,14 @@ buildNpmPackage rec {
 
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
