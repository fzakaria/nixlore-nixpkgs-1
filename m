From: =?utf-8?q?S=C3=A9bastien_Maret?= <sebastien.maret@univ-grenoble-alpes.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gildas: refactor
Date: Wed, 07 May 2025 15:09:33 +0000
Message-ID: <404945.patch.98d125701991@nixpkgs.nixlore.dev>
In-Reply-To: <404945@nixpkgs.nixlore.dev>
References: <404945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404945/commits/98d12570199164ba461df3c38ac51c8b03c1356d
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Refactor the package, following the comments made in #367248 for the
imager package.

 - Change the list of supported platforms

 - Use finalAttrs instead of rec

 - Use makeWrapper to make the wrapper script

 - Apply the patches unconditionally
---
 pkgs/by-name/gi/gildas/cpp-darwin.patch | 10 ++----
 pkgs/by-name/gi/gildas/package.nix      | 45 ++++++++++++++-----------
 pkgs/by-name/gi/gildas/wrapper.patch    | 20 -----------
 3 files changed, 28 insertions(+), 47 deletions(-)
 delete mode 100644 pkgs/by-name/gi/gildas/wrapper.patch

diff --git a/pkgs/by-name/gi/gildas/cpp-darwin.patch b/pkgs/by-name/gi/gildas/cpp-darwin.patch
index 09085c29bf94..13e0ff3897dd 100644
--- a/pkgs/by-name/gi/gildas/cpp-darwin.patch
+++ b/pkgs/by-name/gi/gildas/cpp-darwin.patch
@@ -1,17 +1,13 @@
 diff --git a/admin/Makefile.def b/admin/Makefile.def
-index 0395d9d4f0..932d18f102 100644
+index 27a1c02..43ef322 100644
 --- a/admin/Makefile.def
 +++ b/admin/Makefile.def
-@@ -228,7 +228,11 @@ GLOBAL_DIRTY = $(builddir) *~ TAGS ChangeLog* Makefile.bak
+@@ -228,7 +228,7 @@ GLOBAL_DIRTY = $(builddir) *~ TAGS ChangeLog* Makefile.bak
  # Fortran preprocessing
  
  # Preprocessor command
 -CPP = cpp
-+ifdef GAG_CPP
-+   CPP = $(GAG_CPP)
-+else
-+   CPP = cpp
-+endif
++CPP = $(GAG_CPP)
  
  # Preprocessor generic flags
  GLOBAL_CPPFLAGS += -P -traditional -C
diff --git a/pkgs/by-name/gi/gildas/package.nix b/pkgs/by-name/gi/gildas/package.nix
index c6ca9514111a..34a80a75ce72 100644
--- a/pkgs/by-name/gi/gildas/package.nix
+++ b/pkgs/by-name/gi/gildas/package.nix
@@ -12,6 +12,7 @@
   groff,
   which,
   ncurses,
+  makeWrapper,
 }:
 
 let
@@ -23,7 +24,7 @@ let
   );
 in
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   srcVersion = "jun25a";
   version = "20250601_a";
   pname = "gildas";
@@ -32,8 +33,8 @@ stdenv.mkDerivation rec {
     # For each new release, the upstream developers of Gildas move the
     # source code of the previous release to a different directory
     urls = [
-      "http://www.iram.fr/~gildas/dist/gildas-src-${srcVersion}.tar.xz"
-      "http://www.iram.fr/~gildas/dist/archive/gildas/gildas-src-${srcVersion}.tar.xz"
+      "http://www.iram.fr/~gildas/dist/gildas-src-${finalAttrs.srcVersion}.tar.xz"
+      "http://www.iram.fr/~gildas/dist/archive/gildas/gildas-src-${finalAttrs.srcVersion}.tar.xz"
     ];
     hash = "sha256-DhUGaG96bsZ1NGfDQEujtiM0AUwZBMD42uRpRWI5DX0=";
   };
@@ -45,6 +46,7 @@ stdenv.mkDerivation rec {
     getopt
     gfortran
     which
+    makeWrapper
   ];
 
   buildInputs = [
@@ -54,22 +56,20 @@ stdenv.mkDerivation rec {
     ncurses
   ];
 
-  patches =
-    [ ./wrapper.patch ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      ./clang.patch
-      ./cpp-darwin.patch
-    ];
+  patches = [
+    # Use Clang as the default compiler on Darwin.
+    ./clang.patch
+    # Replace hardcoded cpp with GAG_CPP (see below).
+    ./cpp-darwin.patch
+  ];
 
   env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-unused-command-line-argument";
 
   # Workaround for https://github.com/NixOS/nixpkgs/issues/304528
-  env.GAG_CPP = lib.optionalString stdenv.hostPlatform.isDarwin "${gfortran.outPath}/bin/cpp";
+  env.GAG_CPP = if stdenv.hostPlatform.isDarwin then "${gfortran.outPath}/bin/cpp" else "cpp";
 
   configurePhase = ''
-    substituteInPlace admin/wrapper.sh --replace '%%OUT%%' $out
-    substituteInPlace admin/wrapper.sh --replace '%%PYTHONHOME%%' ${python3Env}
-    substituteInPlace utilities/main/gag-makedepend.pl --replace '/usr/bin/perl' ${perl}/bin/perl
+    substituteInPlace utilities/main/gag-makedepend.pl --replace-fail '/usr/bin/perl' ${lib.getExe perl}
     source admin/gildas-env.sh -c gfortran -o openmp
     echo "gag_doc:        $out/share/doc/" >> kernel/etc/gag.dico.lcl
   '';
@@ -77,12 +77,17 @@ stdenv.mkDerivation rec {
   userExec = "astro class greg mapping sic";
 
   postInstall = ''
-    mkdir -p $out/bin
-    cp -a ../gildas-exe-${srcVersion}/* $out
+    cp -a ../gildas-exe-${finalAttrs.srcVersion}/* $out
     mv $out/$GAG_EXEC_SYSTEM $out/libexec
-    for i in ${userExec} ; do
-      cp admin/wrapper.sh $out/bin/$i
-      chmod 755 $out/bin/$i
+    for i in ${finalAttrs.userExec} ; do
+       makeWrapper $out/libexec/bin/$i $out/bin/$i \
+          --set GAG_ROOT_DIR $out \
+          --set GAG_PATH $out/etc \
+          --set GAG_EXEC_SYSTEM libexec \
+          --set GAG_GAG \$HOME/.gag \
+          --set PYTHONHOME ${python3Env} \
+          --prefix PYTHONPATH : $out/libexec/python \
+          --set LD_LIBRARY_PATH $out/libexec/lib/
     done
   '';
 
@@ -106,7 +111,7 @@ stdenv.mkDerivation rec {
       lib.maintainers.bzizou
       lib.maintainers.smaret
     ];
-    platforms = lib.platforms.all;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 
-}
+})
diff --git a/pkgs/by-name/gi/gildas/wrapper.patch b/pkgs/by-name/gi/gildas/wrapper.patch
deleted file mode 100644
index 3843937bf1bc..000000000000
--- a/pkgs/by-name/gi/gildas/wrapper.patch
+++ /dev/null
@@ -1,20 +0,0 @@
-diff --new-file -r -u gildas-src-feb17d.orig/admin/wrapper.sh gildas-src-feb17d/admin/wrapper.sh
---- gildas-src-feb17d.orig/admin/wrapper.sh	1970-01-01 01:00:00.000000000 +0100
-+++ gildas-src-feb17d/admin/wrapper.sh	2017-05-18 21:00:01.660778782 +0200
-@@ -0,0 +1,16 @@
-+#!/bin/sh -e
-+
-+export GAG_ROOT_DIR="%%OUT%%"
-+export GAG_PATH="${GAG_ROOT_DIR}/etc"
-+export GAG_EXEC_SYSTEM="libexec"
-+export GAG_GAG="${HOME}/.gag"
-+export PYTHONHOME="%%PYTHONHOME%%"
-+if [ -z "\$PYTHONPATH" ]; then
-+  PYTHONPATH="${GAG_ROOT_DIR}/${GAG_EXEC_SYSTEM}/python"
-+else
-+  PYTHONPATH="${GAG_ROOT_DIR}/${GAG_EXEC_SYSTEM}/python:${PYTHONPATH}"
-+fi
-+export PYTHONPATH
-+export LD_LIBRARY_PATH=${GAG_ROOT_DIR}/${GAG_EXEC_SYSTEM}/lib/
-+me=`basename $0`
-+exec ${GAG_ROOT_DIR}/${GAG_EXEC_SYSTEM}/bin/${me} ${*}
