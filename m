From: "uku" <hi@uku.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] convertlit: fix build with GCC 14
Date: Fri, 16 May 2025 10:36:19 +0000
Message-ID: <407582.patch.e15818dfca9e@nixpkgs.nixlore.dev>
In-Reply-To: <407582@nixpkgs.nixlore.dev>
References: <407582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407582/commits/e15818dfca9ee112436803c1b068973c85a34196
X-GitHub-Login: uku3lig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/convertlit/package.nix | 20 +++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/co/convertlit/package.nix b/pkgs/by-name/co/convertlit/package.nix
index 6bc9cd4ffaef..94dec0acec8a 100644
--- a/pkgs/by-name/co/convertlit/package.nix
+++ b/pkgs/by-name/co/convertlit/package.nix
@@ -5,12 +5,14 @@
   libtommath,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "convertlit";
   version = "1.8";
 
   src = fetchzip {
-    url = "http://www.convertlit.com/convertlit${lib.replaceStrings [ "." ] [ "" ] version}src.zip";
+    url = "http://www.convertlit.com/convertlit${
+      lib.replaceStrings [ "." ] [ "" ] finalAttrs.version
+    }src.zip";
     sha256 = "182nsin7qscgbw2h92m0zadh3h8q410h5cza6v486yjfvla3dxjx";
     stripRoot = false;
   };
@@ -19,18 +21,22 @@ stdenv.mkDerivation rec {
 
   hardeningDisable = [ "format" ];
 
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration";
+
+  postPatch = ''
+    substituteInPlace clit18/Makefile --replace gcc \$\(CC\)
+    substituteInPlace clit18/Makefile --replace ../libtommath-0.30/libtommath.a -ltommath
+  '';
+
   buildPhase = ''
     cd lib
     make
     cd ../clit18
-    substituteInPlace Makefile \
-      --replace ../libtommath-0.30/libtommath.a -ltommath
     make
   '';
 
   installPhase = ''
-    mkdir -p $out/bin
-    cp clit $out/bin
+    install -Dm755 clit $out/bin/clit
   '';
 
   meta = {
@@ -40,4 +46,4 @@ stdenv.mkDerivation rec {
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.linux;
   };
-}
+})
