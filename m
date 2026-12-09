From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] syslinux: fix perl shebangs in output, clean up
Date: Wed, 09 Dec 2026 22:09:38 +0000
Message-ID: <600051.patch.5ae7c8acc4fb@nixpkgs.nixlore.dev>
In-Reply-To: <600051@nixpkgs.nixlore.dev>
References: <600051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600051/commits/5ae7c8acc4fb83a3cf8362c9e236675e56761af9
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need perl in buildInputs to patch various files in the output.

`type -P` can fail silently, just substitute directly.
---
 pkgs/by-name/sy/syslinux/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sy/syslinux/package.nix b/pkgs/by-name/sy/syslinux/package.nix
index c7e330864c6f..a72088771225 100644
--- a/pkgs/by-name/sy/syslinux/package.nix
+++ b/pkgs/by-name/sy/syslinux/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromRepoOrCz,
+  coreutils,
   gnu-efi,
   fetchpatch,
   libuuid,
@@ -58,8 +59,8 @@ stdenv.mkDerivation {
     ];
 
   postPatch = ''
-    substituteInPlace Makefile --replace-fail /bin/pwd $(type -P pwd)
-    substituteInPlace utils/ppmtolss16 --replace-fail /usr/bin/perl $(type -P perl)
+    substituteInPlace Makefile --replace-fail /bin/pwd ${lib.getExe' coreutils "pwd"}
+    substituteInPlace utils/ppmtolss16 --replace-fail /usr/bin/perl ${perl.interpreter}
 
     # fix tests
     substituteInPlace tests/unittest/include/unittest/unittest.h \
@@ -68,7 +69,6 @@ stdenv.mkDerivation {
 
   nativeBuildInputs = [
     nasm
-    perl
     python3
     makeWrapper
   ];
@@ -76,6 +76,7 @@ stdenv.mkDerivation {
   buildInputs = [
     libuuid
     gnu-efi
+    perl
   ];
 
   strictDeps = true;
@@ -106,7 +107,7 @@ stdenv.mkDerivation {
     "SBINDIR=$(out)/sbin"
     "DATADIR=$(out)/share"
     "MANDIR=$(out)/share/man"
-    "PERL=perl"
+    "PERL=${perl.interpreter}"
     "HEXDATE=0x00000000"
     # Works around confusing (unrelated) error messages when upx is not made available
     "UPX=false"
@@ -134,7 +135,7 @@ stdenv.mkDerivation {
 
   postInstall = ''
     wrapProgram $out/bin/syslinux \
-      --prefix PATH : "${mtools}/bin"
+      --prefix PATH : "${lib.getBin mtools}"
 
     # Delete com32 headers to save space, nobody seems to be using them
     rm -rf $out/share/syslinux/com32
