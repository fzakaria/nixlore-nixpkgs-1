From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] pmix: enable on all platforms
Date: Wed, 07 Aug 2024 15:58:12 +0000
Message-ID: <333016.patch.3019956f12fd@nixpkgs.nixlore.dev>
In-Reply-To: <333016@nixpkgs.nixlore.dev>
References: <333016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333016/commits/3019956f12fd4c2936e8e33ceb203909d52aa9b1
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disable multiple outputs on non Linux platforms, and don't perform
wrapper-data substitution on non-Linux platforms.
---
 pkgs/development/libraries/pmix/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/pmix/default.nix b/pkgs/development/libraries/pmix/default.nix
index 2f4a616f76e3..ed3496b45852 100644
--- a/pkgs/development/libraries/pmix/default.nix
+++ b/pkgs/development/libraries/pmix/default.nix
@@ -33,6 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   outputs = [
     "out"
+  ] ++ lib.optionals stdenv.isLinux [
     "dev"
   ];
 
@@ -80,6 +81,11 @@ stdenv.mkDerivation (finalAttrs: {
     moveToOutput "bin/pmixcc" "''${!outputDev}"
     moveToOutput "share/pmix/pmixcc-wrapper-data.txt" "''${!outputDev}"
 
+    ''
+    # From some reason the Darwin build doesn't include this file, so we
+    # currently disable this substitution for any non-Linux platform, until a
+    # Darwin user will care enough about this cross platform fix.
+    + lib.optionalString stdenv.isLinux ''
     # Pin the compiler to the current version in a cross compiler friendly way.
     # Same pattern as for openmpi (see https://github.com/NixOS/nixpkgs/pull/58964#discussion_r275059427).
     substituteInPlace "''${!outputDev}"/share/pmix/pmixcc-wrapper-data.txt \
@@ -88,6 +94,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   postFixup = ''
+  '' + lib.optionalString (lib.elem "dev" finalAttrs.outputs) ''
     # The build info (parameters to ./configure) are hardcoded
     # into the library. This clears all references to $dev/include.
     remove-references-to -t "''${!outputDev}" $(readlink -f $out/lib/libpmix.so)
@@ -109,6 +116,5 @@ stdenv.mkDerivation (finalAttrs: {
       markuskowa
       doronbehar
     ];
-    platforms = lib.platforms.linux;
   };
 })
