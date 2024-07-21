From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] ghc: Use more precise verbage and conditions for ELF binary distributions
Date: Sun, 21 Jul 2024 00:41:21 +0000
Message-ID: <328785.patch.c812bce50c39@nixpkgs.nixlore.dev>
In-Reply-To: <328785@nixpkgs.nixlore.dev>
References: <328785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328785/commits/c812bce50c399e96394cb799ffb67c87a58e95d2
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: John Ericson <git@JohnEricson.me>
---
 pkgs/development/compilers/ghc/8.10.7-binary.nix | 6 +++---
 pkgs/development/compilers/ghc/9.2.4-binary.nix  | 6 +++---
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/compilers/ghc/8.10.7-binary.nix b/pkgs/development/compilers/ghc/8.10.7-binary.nix
index cad860cccdcd..dff7e8a3078f 100644
--- a/pkgs/development/compilers/ghc/8.10.7-binary.nix
+++ b/pkgs/development/compilers/ghc/8.10.7-binary.nix
@@ -301,7 +301,7 @@ stdenv.mkDerivation rec {
           -exec sed -i "s@FFI_LIB_DIR@FFI_LIB_DIR ${numactl.out}/lib@g" {} \;
     '' +
     # Rename needed libraries and binaries, fix interpreter
-    lib.optionalString (stdenv.isLinux || stdenv.isFreeBSD) ''
+    lib.optionalString stdenv.hostPlatform.isElf ''
       find . -type f -executable -exec patchelf \
           --interpreter ${stdenv.cc.bintools.dynamicLinker} {} \;
     '' +
@@ -363,9 +363,9 @@ stdenv.mkDerivation rec {
   # This is extremely bogus and should be investigated.
   dontStrip = if stdenv.hostPlatform.isMusl then true else false; # `if` for explicitness
 
-  # On Linux/FreeBSD, use patchelf to modify the executables so that they can
+  # Use patchelf to modify ELF executables so that they can
   # find editline/gmp.
-  postFixup = lib.optionalString (stdenv.isLinux || stdenv.isFreeBSD)
+  postFixup = lib.optionalString stdenv.hostPlatform.isElf
     (if stdenv.hostPlatform.isAarch64 then
       # Keep rpath as small as possible on aarch64 for patchelf#244.  All Elfs
       # are 2 directories deep from $out/lib, so pooling symlinks there makes
diff --git a/pkgs/development/compilers/ghc/9.2.4-binary.nix b/pkgs/development/compilers/ghc/9.2.4-binary.nix
index 70a22d7d1ae0..a0829ad30d52 100644
--- a/pkgs/development/compilers/ghc/9.2.4-binary.nix
+++ b/pkgs/development/compilers/ghc/9.2.4-binary.nix
@@ -282,7 +282,7 @@ stdenv.mkDerivation rec {
           -exec sed -i "s@FFI_LIB_DIR@FFI_LIB_DIR ${numactl.out}/lib@g" {} \;
     '' +
     # Rename needed libraries and binaries, fix interpreter
-    lib.optionalString (stdenv.isLinux || stdenv.isFreeBSD) ''
+    lib.optionalString stdenv.hostPlatform.isElf ''
       find . -type f -executable -exec patchelf \
           --interpreter ${stdenv.cc.bintools.dynamicLinker} {} \;
     '';
@@ -330,9 +330,9 @@ stdenv.mkDerivation rec {
   # This is extremely bogus and should be investigated.
   dontStrip = if stdenv.hostPlatform.isMusl then true else false; # `if` for explicitness
 
-  # On Linux/FreeBSD, use patchelf to modify the executables so that they can
+  # Use patchelf to modify ELF executables so that they can
   # find editline/gmp.
-  postFixup = lib.optionalString ((stdenv.isLinux || stdenv.isFreeBSD) && !(binDistUsed.isStatic or false))
+  postFixup = lib.optionalString (stdenv.hostPlatform.isElf && !(binDistUsed.isStatic or false))
     (if stdenv.hostPlatform.isAarch64 then
       # Keep rpath as small as possible on aarch64 for patchelf#244.  All Elfs
       # are 2 directories deep from $out/lib, so pooling symlinks there makes
