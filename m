From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [wip] tinycc: 0.9.27-unstable-2022-07-15 -> 0.9.27-unstable-2024-04-27
Date: Mon, 06 May 2024 00:57:58 +0000
Message-ID: <309416.patch.ecb996974483@nixpkgs.nixlore.dev>
In-Reply-To: <309416@nixpkgs.nixlore.dev>
References: <309416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309416/commits/ecb996974483b26816dd86cca69a220c378ffdec
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/tinycc/default.nix | 21 ++++++++++---------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/compilers/tinycc/default.nix b/pkgs/development/compilers/tinycc/default.nix
index a848accf1666..f8d92c6acc9f 100644
--- a/pkgs/development/compilers/tinycc/default.nix
+++ b/pkgs/development/compilers/tinycc/default.nix
@@ -10,15 +10,16 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tcc";
-  version = "0.9.27-unstable-2022-07-15";
+  version = "0.9.27-unstable-2024-04-27";
 
   src = fetchFromRepoOrCz {
     repo = "tinycc";
-    rev = "af1abf1f45d45b34f0b02437f559f4dfdba7d23c";
-    hash = "sha256-jY0P2GErmo//YBaz6u4/jj/voOE3C2JaIDRmo0orXN8=";
+    rev = "0aca861194089e9122faa7d04717f45a9b412287";
+    hash = "sha256-W5EnOMbmy++BX6ivtivVcVx5ngmMOWiOd3iIQK3RLgw=";
   };
 
-  outputs = [ "out" "info" "man" ];
+  # dev and lib were removed, since palceholder can't find them
+  outputs = [ "out" "doc" "info" "man" ];
 
   nativeBuildInputs = [
     copyPkgconfigItems
@@ -41,8 +42,8 @@ stdenv.mkDerivation (finalAttrs: {
       ];
       variables = {
         prefix = "${placeholder "out"}";
-        includedir = "${placeholder "dev"}/include";
-        libdir = "${placeholder "lib"}/lib";
+        includedir = "${placeholder "out"}/include";
+        libdir = "${placeholder "out"}/lib";
       };
       description = "Tiny C compiler backend";
     };
@@ -50,10 +51,6 @@ stdenv.mkDerivation (finalAttrs: {
     (makePkgconfigItem libtcc-pcitem)
   ];
 
-  postPatch = ''
-    patchShebangs texi2pod.pl
-  '';
-
   configureFlags = [
     "--cc=$CC"
     "--ar=$AR"
@@ -66,6 +63,10 @@ stdenv.mkDerivation (finalAttrs: {
     "--config-musl"
   ];
 
+  postPatch = ''
+    patchShebangs texi2pod.pl
+  '';
+
   preConfigure = let
     # To avoid "malformed 32-bit x.y.z" error on mac when using clang
     versionIsClean = version:
