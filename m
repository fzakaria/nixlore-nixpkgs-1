From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] gd: build against fontconfig unconditionally
Date: Thu, 20 Mar 2025 09:38:26 +0000
Message-ID: <391525.patch.cbbb75996cc6@nixpkgs.nixlore.dev>
In-Reply-To: <391525@nixpkgs.nixlore.dev>
References: <391525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391525/commits/cbbb75996cc6d5e7b4dd23de3d843c999966f4e9
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fontconfig support does not depend on X and enabling it irrespective of
the withXorg argument is necessary to build a number of packages
generating documentation with Doxygen, including wayland, in an X‐less
environment.

The package can still be built without fontconfig support if needed by
setting the fontconfig argument to null.
---
 pkgs/by-name/gd/gd/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gd/gd/package.nix b/pkgs/by-name/gd/gd/package.nix
index 022385815411..2d3992fab4d2 100644
--- a/pkgs/by-name/gd/gd/package.nix
+++ b/pkgs/by-name/gd/gd/package.nix
@@ -53,6 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     zlib
     freetype
+    fontconfig
     libpng
     libjpeg
     libwebp
@@ -60,7 +61,6 @@ stdenv.mkDerivation (finalAttrs: {
     libavif
   ]
   ++ lib.optionals withXorg [
-    fontconfig
     libxpm
   ];
 
