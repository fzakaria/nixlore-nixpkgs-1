From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] argyllcms: use pkg-config for link flags
Date: Thu, 10 Oct 2024 09:21:55 +0000
Message-ID: <347700.patch.853eabcf95a9@nixpkgs.nixlore.dev>
In-Reply-To: <347700@nixpkgs.nixlore.dev>
References: <347700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347700/commits/853eabcf95a9d2b80ace5c993e8c74743a585488
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes building statically, and probably other things.
---
 pkgs/by-name/ar/argyllcms/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ar/argyllcms/package.nix b/pkgs/by-name/ar/argyllcms/package.nix
index 6be38192886f..a1c3d3eb4141 100644
--- a/pkgs/by-name/ar/argyllcms/package.nix
+++ b/pkgs/by-name/ar/argyllcms/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   fetchzip,
   jam,
+  pkg-config,
   unzip,
   libX11,
   libXxf86vm,
@@ -37,6 +38,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     jam
+    pkg-config
     unzip
   ];
 
@@ -70,7 +72,10 @@ stdenv.mkDerivation rec {
       -s HAVE_PNG=true
       -s HAVE_Z=true
       -s HAVE_SSL=true
-      -s LINKFLAGS="-ljpeg -ltiff -lpng -lz -lssl"
+      -s LINKFLAGS="$($PKG_CONFIG --libs libjpeg libtiff-4 libpng zlib libssl)"
+      -s GUILINKFLAGS="$($PKG_CONFIG --libs x11 xext xxf86vm xinerama xrandr xau xdmcp xscrnsaver)"
+    )
+
     export AR="$AR rusc"
   '';
 
