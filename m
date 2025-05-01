From: "eilvelia" <hi@eilvelia.cat>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libtcod: fix build
Date: Thu, 01 May 2025 17:58:52 +0000
Message-ID: <403376.patch.8b057ae9d77e@nixpkgs.nixlore.dev>
In-Reply-To: <403376@nixpkgs.nixlore.dev>
References: <403376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403376/commits/8b057ae9d77e861413bea6e20f3209044226847e
X-GitHub-Login: eilvelia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes missing libX11 dependency after 7aeac03f40021f4b213d460ef5813e52184368db.

Ignores the implicit-int and incompatible-pointer-types warnings.
---
 pkgs/by-name/li/libtcod/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/li/libtcod/package.nix b/pkgs/by-name/li/libtcod/package.nix
index 78128320f587..75969c606f62 100644
--- a/pkgs/by-name/li/libtcod/package.nix
+++ b/pkgs/by-name/li/libtcod/package.nix
@@ -6,6 +6,7 @@
   SDL,
   libGLU,
   libGL,
+  libX11,
   upx,
   zlib,
 }:
@@ -36,10 +37,16 @@ stdenv.mkDerivation {
     SDL
     libGLU
     libGL
+    libX11
     upx
     zlib
   ];
 
+  env.NIX_CFLAGS_COMPILE = lib.concatStringsSep " " [
+    "-Wno-error=implicit-int"
+    "-Wno-error=incompatible-pointer-types"
+  ];
+
   meta = {
     description = "API for roguelike games";
     homepage = "http://roguecentral.org/doryen/libtcod/";
