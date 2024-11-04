From: "rczb" <rc-zb@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] s7: move patchPhase to postPatch, fix installCheck problem
Date: Mon, 04 Nov 2024 03:59:37 +0000
Message-ID: <353573.patch.757989eb988e@nixpkgs.nixlore.dev>
In-Reply-To: <353573@nixpkgs.nixlore.dev>
References: <353573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353573/commits/757989eb988e476480b74209fd9545d219155457
X-GitHub-Login: rc-zb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/s7/s7/package.nix | 55 ++++++++++++++++++++++++----------
 1 file changed, 39 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/s7/s7/package.nix b/pkgs/by-name/s7/s7/package.nix
index 4338358ed1af..59823d1d2073 100644
--- a/pkgs/by-name/s7/s7/package.nix
+++ b/pkgs/by-name/s7/s7/package.nix
@@ -2,11 +2,17 @@
   lib,
   fetchFromGitLab,
   stdenv,
-  notcurses,
+
+  flint3,
   gmp,
-  mpfr,
   libmpc,
-  flint3,
+  mpfr,
+  notcurses,
+
+  gsl,
+  man,
+  pkg-config,
+
   unstableGitUpdater,
   writeScript,
 }:
@@ -33,13 +39,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   # The following scripts are modified from [Guix's](https://packages.guix.gnu.org/packages/s7/).
 
-  patchPhase = ''
-    runHook prePatch
-
+  postPatch = ''
     substituteInPlace s7.c \
         --replace-fail libc_s7.so $out/lib/libc_s7.so
-
-    runHook postPatch
   '';
 
   buildPhase = ''
@@ -78,11 +80,6 @@ stdenv.mkDerivation (finalAttrs: {
         -O2 -I. \
         -ldl -lm
 
-    cc ffitest.c s7.o -o ffitest \
-        -I. \
-        -Wl,-export-dynamic \
-        -ldl -lm
-
     ./s7-repl libc.scm
 
     runHook postBuild
@@ -99,9 +96,9 @@ stdenv.mkDerivation (finalAttrs: {
     dst_doc=$out/share/doc/s7
     mkdir -p $dst_bin $dst_lib $dst_inc $dst_share $dst_scm $dst_doc
 
-    cp -pr -t $dst_bin s7-repl s7-nrepl
+    mv -t $dst_bin s7-repl s7-nrepl
     ln -s s7-nrepl $dst_bin/s7
-    cp -pr -t $dst_lib libarb_s7.so libnotcurses_s7.so libc_s7.so
+    mv -t $dst_lib libarb_s7.so libnotcurses_s7.so libc_s7.so
     cp -pr -t $dst_share s7.c
     cp -pr -t $dst_inc s7.h
     cp -pr -t $dst_scm *.scm
@@ -112,10 +109,36 @@ stdenv.mkDerivation (finalAttrs: {
 
   doInstallCheck = true;
 
+  nativeInstallCheckInputs = [
+    man
+    pkg-config
+  ];
+
+  installCheckInputs = [
+    gsl
+  ];
+
+  /*
+    XXX: The upstream assumes that `$HOME` is `/home/$USER`, and the source files
+    lie in `$HOME/cl` . The script presented here uses a fake `$USER` and a
+    symbolic linked `$HOME/cl` , which make the test suite work but do not meet
+    the conditions completely.
+  */
   installCheckPhase = ''
     runHook preInstallCheck
 
-    $dst_bin/s7-repl s7test.scm
+    cc ffitest.c s7.o -o ffitest \
+        -I. \
+        -Wl,-export-dynamic \
+        -ldl -lm
+    mv ffitest $dst_bin
+    mkdir -p nix-build/home
+    ln -sr . nix-build/home/cl
+
+    USER=nix-s7-builder PATH="$dst_bin:$PATH" HOME=$PWD/nix-build/home \
+        s7-repl s7test.scm
+
+    rm $dst_bin/ffitest
 
     runHook postInstallCheck
   '';
