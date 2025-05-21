From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lapack: fix static build
Date: Wed, 21 May 2025 10:53:53 +0000
Message-ID: <409364.patch.5c1b7f1975bd@nixpkgs.nixlore.dev>
In-Reply-To: <409364@nixpkgs.nixlore.dev>
References: <409364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409364/commits/5c1b7f1975bdd15289f3f15f43c7db587d9b08e2
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lapack/package.nix | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/la/lapack/package.nix b/pkgs/by-name/la/lapack/package.nix
index 017c84213760..ba24b000b827 100644
--- a/pkgs/by-name/la/lapack/package.nix
+++ b/pkgs/by-name/la/lapack/package.nix
@@ -9,12 +9,16 @@
 
 let
 
+  libraryExtension = stdenv.hostPlatform.extensions.sharedLibrary or ".a";
   version = "3";
   canonicalExtension =
     if stdenv.hostPlatform.isLinux then
-      "${stdenv.hostPlatform.extensions.sharedLibrary}.${version}"
+      if stdenv.hostPlatform.extensions ? sharedLibrary then
+        "${stdenv.hostPlatform.extensions.sharedLibrary}.${version}"
+      else
+        ".a"
     else
-      stdenv.hostPlatform.extensions.sharedLibrary;
+      libraryExtension;
 
   lapackImplementation = lib.getName lapackProvider;
   lapackProvider' =
@@ -71,14 +75,14 @@ stdenv.mkDerivation {
       chmod +w $out/lib/liblapack${canonicalExtension}
 
     ''
-    + (lib.optionalString stdenv.hostPlatform.isElf ''
+    + (lib.optionalString (stdenv.hostPlatform.isElf && !stdenv.hostPlatform.isStatic) ''
       patchelf --set-soname liblapack${canonicalExtension} $out/lib/liblapack${canonicalExtension}
       patchelf --set-rpath "$(patchelf --print-rpath $out/lib/liblapack${canonicalExtension}):${lapackProvider'}/lib" $out/lib/liblapack${canonicalExtension}
     '')
     + ''
 
-        if [ "$out/lib/liblapack${canonicalExtension}" != "$out/lib/liblapack${stdenv.hostPlatform.extensions.sharedLibrary}" ]; then
-          ln -s $out/lib/liblapack${canonicalExtension} "$out/lib/liblapack${stdenv.hostPlatform.extensions.sharedLibrary}"
+        if [ "$out/lib/liblapack${canonicalExtension}" != "$out/lib/liblapack${libraryExtension}" ]; then
+          ln -s $out/lib/liblapack${canonicalExtension} "$out/lib/liblapack${libraryExtension}"
         fi
 
         install -D ${lib.getDev lapack-reference}/include/lapack.h $dev/include/lapack.h
@@ -102,7 +106,7 @@ stdenv.mkDerivation {
         chmod +w $out/lib/liblapacke${canonicalExtension}
 
     ''
-    + (lib.optionalString stdenv.hostPlatform.isElf ''
+    + (lib.optionalString (stdenv.hostPlatform.isElf && !stdenv.hostPlatform.isStatic) ''
       patchelf --set-soname liblapacke${canonicalExtension} $out/lib/liblapacke${canonicalExtension}
       patchelf --set-rpath "$(patchelf --print-rpath $out/lib/liblapacke${canonicalExtension}):${lib.getLib lapackProvider'}/lib" $out/lib/liblapacke${canonicalExtension}
     '')
@@ -125,7 +129,7 @@ stdenv.mkDerivation {
     + lib.optionalString (lapackImplementation == "mkl") ''
       mkdir -p $out/nix-support
       echo 'export MKL_INTERFACE_LAYER=${lib.optionalString isILP64 "I"}LP64,GNU' > $out/nix-support/setup-hook
-      ln -s $out/lib/liblapack${canonicalExtension} $out/lib/libmkl_rt${stdenv.hostPlatform.extensions.sharedLibrary}
+      ln -s $out/lib/liblapack${canonicalExtension} $out/lib/libmkl_rt${libraryExtension}
       ln -sf ${lapackProvider'}/include/* $dev/include
     ''
   );
