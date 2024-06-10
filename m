From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libass: remove unused rasterizerSupport option
Date: Mon, 10 Jun 2024 06:15:54 +0000
Message-ID: <318706.patch.f2912243332d@nixpkgs.nixlore.dev>
In-Reply-To: <318706@nixpkgs.nixlore.dev>
References: <318706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318706/commits/f2912243332d54f2ee3df308b9f7b23e272d0270
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The corresponding configure flag was removed in 0.14.0:
https://github.com/libass/libass/commit/8216c097f019845751d39dffdbb2b2b2a3bb0bc3
---
 pkgs/by-name/li/libass/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/li/libass/package.nix b/pkgs/by-name/li/libass/package.nix
index db5603ac4aea..4a33fb314bb6 100644
--- a/pkgs/by-name/li/libass/package.nix
+++ b/pkgs/by-name/li/libass/package.nix
@@ -1,7 +1,6 @@
 { lib, stdenv, fetchurl, pkg-config, yasm
 , freetype, fribidi, harfbuzz
 , fontconfigSupport ? true, fontconfig ? null # fontconfig support
-, rasterizerSupport ? false # Internal rasterizer
 , largeTilesSupport ? false # Use larger tiles in the rasterizer
 , libiconv
 , darwin
@@ -22,7 +21,6 @@ stdenv.mkDerivation rec {
 
   configureFlags = [
     (lib.enableFeature fontconfigSupport "fontconfig")
-    (lib.enableFeature rasterizerSupport "rasterizer")
     (lib.enableFeature largeTilesSupport "large-tiles")
   ];
 
