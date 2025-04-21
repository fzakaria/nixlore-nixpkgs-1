From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] faudio: 25.02 -> 25.04
Date: Mon, 21 Apr 2025 22:59:27 +0000
Message-ID: <400677.patch.c545bb8bdcef@nixpkgs.nixlore.dev>
In-Reply-To: <400677@nixpkgs.nixlore.dev>
References: <400677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400677/commits/c545bb8bdcef3a0014b694d382fff2d279185835
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/FNA-XNA/FAudio/compare/25.02...25.04

Changelog: https://github.com/FNA-XNA/FAudio/releases/tag/25.04
---
 pkgs/by-name/fa/faudio/package.nix | 24 ++++++++++++------------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/fa/faudio/package.nix b/pkgs/by-name/fa/faudio/package.nix
index 64b8c69ca56e..4bc13c6f2c03 100644
--- a/pkgs/by-name/fa/faudio/package.nix
+++ b/pkgs/by-name/fa/faudio/package.nix
@@ -3,32 +3,32 @@
   stdenv,
   fetchFromGitHub,
   cmake,
-  SDL2,
+  sdl3,
 }:
 
 #TODO: tests
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "faudio";
-  version = "25.02";
+  version = "25.04";
 
   src = fetchFromGitHub {
     owner = "FNA-XNA";
     repo = "FAudio";
-    rev = version;
-    sha256 = "sha256-nPU225LLQYN0D1LUsp9XGm2bCcB5WLpD3TcGDiWCe0c=";
+    tag = finalAttrs.version;
+    hash = "sha256-nYpolFizEWCSI/YENViMKDu7ExpFpPivH5RnS7PMfkA=";
   };
 
   nativeBuildInputs = [ cmake ];
 
-  buildInputs = [ SDL2 ];
+  buildInputs = [ sdl3 ];
 
-  meta = with lib; {
+  meta = {
     description = "XAudio reimplementation focusing to develop a fully accurate DirectX audio library";
     homepage = "https://github.com/FNA-XNA/FAudio";
-    changelog = "https://github.com/FNA-XNA/FAudio/releases/tag/${version}";
-    license = licenses.zlib;
-    platforms = platforms.unix;
-    maintainers = [ maintainers.marius851000 ];
+    changelog = "https://github.com/FNA-XNA/FAudio/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.zlib;
+    platforms = lib.platforms.unix;
+    maintainers = [ lib.maintainers.marius851000 ];
   };
-}
+})
