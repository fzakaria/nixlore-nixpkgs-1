From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cosmopolitan: 2.2 -> 4.0.2
Date: Sun, 20 Apr 2025 13:52:22 +0000
Message-ID: <400333.patch.9251c4616cec@nixpkgs.nixlore.dev>
In-Reply-To: <400333@nixpkgs.nixlore.dev>
References: <400333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400333/commits/9251c4616cec088aa7134a2d014a8fbfb9d69b07
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jart/cosmopolitan/compare/2.2...4.0.2
---
 pkgs/by-name/co/cosmocc/hello.c              |  6 +++
 pkgs/by-name/co/cosmocc/package.nix          | 51 ++++++++++++++++++++
 pkgs/by-name/co/cosmopolitan/cosmocc.nix     | 27 -----------
 pkgs/by-name/co/cosmopolitan/fix-paths.patch |  7 ++-
 pkgs/by-name/co/cosmopolitan/hello.c         |  6 ---
 pkgs/by-name/co/cosmopolitan/package.nix     | 37 +++++++-------
 pkgs/top-level/all-packages.nix              |  4 +-
 7 files changed, 81 insertions(+), 57 deletions(-)
 create mode 100644 pkgs/by-name/co/cosmocc/hello.c
 create mode 100644 pkgs/by-name/co/cosmocc/package.nix
 delete mode 100644 pkgs/by-name/co/cosmopolitan/cosmocc.nix
 delete mode 100644 pkgs/by-name/co/cosmopolitan/hello.c

diff --git a/pkgs/by-name/co/cosmocc/hello.c b/pkgs/by-name/co/cosmocc/hello.c
new file mode 100644
index 000000000000..f8edd23561eb
--- /dev/null
+++ b/pkgs/by-name/co/cosmocc/hello.c
@@ -0,0 +1,6 @@
+#include <stdio.h>
+
+int main() {
+    printf("Hello world!\n");
+    return 0;
+}
diff --git a/pkgs/by-name/co/cosmocc/package.nix b/pkgs/by-name/co/cosmocc/package.nix
new file mode 100644
index 000000000000..ea2ed02fc07c
--- /dev/null
+++ b/pkgs/by-name/co/cosmocc/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchzip,
+  runCommand,
+  cosmocc,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "cosmocc";
+  version = "4.0.2";
+
+  cosmopolitan-cosmocc = fetchzip {
+    url = "https://github.com/jart/cosmopolitan/releases/download/${finalAttrs.version}/cosmocc-${finalAttrs.version}.zip";
+    hash = "sha256-6KZv7KU2rJhwfc9k6z9I6ZdfIS1KqRFLZUo8YyuD7ZY=";
+    stripRoot = false;
+  };
+
+  dontUnpack = true;
+  dontConfigure = true;
+  doCheck = false;
+  dontFixup = true;
+  dontStrip = true;
+  dontPatchELF = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    ln -s ${finalAttrs.cosmopolitan-cosmocc} $out
+
+    runHook postInstall
+  '';
+
+  passthru.tests.cc = runCommand "c-test" { } ''
+    ${cosmocc}/bin/cosmocc ${./hello.c}
+    ./a.out > $out
+  '';
+
+  meta = {
+    description = "compilers for Cosmopolitan C/C++ programs";
+    homepage = "https://github.com/jart/cosmopolitan";
+    downloadPage = "https://cosmo.zip/pub/cosmocc";
+    license = lib.licenses.isc;
+    maintainers = lib.teams.cosmopolitan.members;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    platforms = [
+      "aarch64-linux"
+      "x86_64-linux"
+    ];
+  };
+})
diff --git a/pkgs/by-name/co/cosmopolitan/cosmocc.nix b/pkgs/by-name/co/cosmopolitan/cosmocc.nix
deleted file mode 100644
index ee882d691483..000000000000
--- a/pkgs/by-name/co/cosmopolitan/cosmocc.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{ runCommand, cosmopolitan }:
-
-let
-  cosmocc =
-    runCommand "cosmocc-${cosmopolitan.version}"
-      {
-        pname = "cosmocc";
-        inherit (cosmopolitan) version;
-
-        passthru.tests = {
-          cc = runCommand "c-test" { } ''
-            ${cosmocc}/bin/cosmocc ${./hello.c}
-            ./a.out > $out
-          '';
-        };
-
-        meta = cosmopolitan.meta // {
-          description = "compilers for Cosmopolitan C/C++ programs";
-        };
-      }
-      ''
-        mkdir -p $out/bin
-        install ${cosmopolitan.dist}/tool/scripts/{cosmocc,cosmoc++} $out/bin
-        sed 's|/opt/cosmo\([ /]\)|${cosmopolitan.dist}\1|g' -i $out/bin/*
-      '';
-in
-cosmocc
diff --git a/pkgs/by-name/co/cosmopolitan/fix-paths.patch b/pkgs/by-name/co/cosmopolitan/fix-paths.patch
index 85c59f3f12a3..552d308a8a22 100644
--- a/pkgs/by-name/co/cosmopolitan/fix-paths.patch
+++ b/pkgs/by-name/co/cosmopolitan/fix-paths.patch
@@ -1,12 +1,11 @@
 --- a/test/tool/plinko/plinko_test.c
 +++ b/test/tool/plinko/plinko_test.c
-@@ -91,8 +91,8 @@ TEST(plinko, worksOrPrintsNiceError) {
+@@ -89,7 +89,7 @@
      sigaction(SIGQUIT, &savequit, 0);
      sigaction(SIGPIPE, &savepipe, 0);
      sigprocmask(SIG_SETMASK, &savemask, 0);
-     execve("bin/plinko.com", (char *const[]){"bin/plinko.com", 0},
--           (char *const[]){0});
-+           (char *const[]){"PATH=@coreutils@/bin", 0});
+-    execve("bin/plinko", (char *const[]){"bin/plinko", 0}, (char *const[]){0});
++    execve("bin/plinko", (char *const[]){"bin/plinko", 0}, (char *const[]){"PATH=@coreutils@/bin", 0});
      _exit(127);
    }
    close(pfds[0][0]);
diff --git a/pkgs/by-name/co/cosmopolitan/hello.c b/pkgs/by-name/co/cosmopolitan/hello.c
deleted file mode 100644
index f8edd23561eb..000000000000
--- a/pkgs/by-name/co/cosmopolitan/hello.c
+++ /dev/null
@@ -1,6 +0,0 @@
-#include <stdio.h>
-
-int main() {
-    printf("Hello world!\n");
-    return 0;
-}
diff --git a/pkgs/by-name/co/cosmopolitan/package.nix b/pkgs/by-name/co/cosmopolitan/package.nix
index be57b9ed5d4d..272c636f0e14 100644
--- a/pkgs/by-name/co/cosmopolitan/package.nix
+++ b/pkgs/by-name/co/cosmopolitan/package.nix
@@ -1,23 +1,23 @@
 {
   lib,
-  stdenv,
+  stdenvNoCC,
   fetchFromGitHub,
   bintools-unwrapped,
-  callPackage,
   coreutils,
   replaceVars,
   unzip,
+  cosmocc,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "cosmopolitan";
-  version = "2.2";
+  version = "4.0.2";
 
   src = fetchFromGitHub {
     owner = "jart";
     repo = "cosmopolitan";
-    rev = finalAttrs.version;
-    hash = "sha256-DTL1dXH+LhaxWpiCrsNjV74Bw5+kPbhEAA2Z1NKiPDk=";
+    tag = finalAttrs.version;
+    hash = "sha256-NaWQK7SkqS3rrGG95dEjq8ptXogYU4bNndoXPU2rXnM=";
   };
 
   patches = [
@@ -27,6 +27,12 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  postPatch = ''
+    sed -i '/^DOWNLOAD := $(shell build\/download-cosmocc.sh /d' Makefile
+    mkdir .cosmocc
+    ln -s ${cosmocc} .cosmocc/3.9.2
+  '';
+
   nativeBuildInputs = [
     bintools-unwrapped
     unzip
@@ -41,7 +47,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   # slashes are significant because upstream uses o/$(MODE)/foo.o
   buildFlags = [
-    "o/cosmopolitan.h"
     "o//cosmopolitan.a"
     "o//libc/crt/crt.o"
     "o//ape/ape.o"
@@ -63,8 +68,10 @@ stdenv.mkDerivation (finalAttrs: {
         "test/libc/calls/sched_setscheduler_test.c"
         "test/libc/thread/pthread_create_test.c"
         "test/libc/calls/getgroups_test.c"
-        # fails
-        "test/libc/stdio/posix_spawn_test.c"
+        "test/libc/calls/getprogramexecutablename_test.c"
+        "test/libc/proc/posix_spawn_test.c"
+        # Operation not permitted
+        "test/libc/calls/cachestat_test.c"
       ];
     in
     lib.concatStringsSep ";\n" (map (t: "rm -v ${t}") failingTests);
@@ -72,22 +79,14 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/{include,lib}
-    install o/cosmopolitan.h $out/include
-    install o/cosmopolitan.a o/libc/crt/crt.o o/ape/ape.{o,lds} o/ape/ape-no-modify-self.o $out/lib
+    install -Dm644 o/cosmopolitan.a o/libc/crt/crt.o o/ape/ape.{o,lds} o/ape/ape-no-modify-self.o -t $out/lib
     cp -RT . "$dist"
 
     runHook postInstall
   '';
 
-  passthru = {
-    cosmocc = callPackage ./cosmocc.nix {
-      cosmopolitan = finalAttrs.finalPackage;
-    };
-  };
-
   meta = {
-    homepage = "https://justine.lol/cosmopolitan/";
+    homepage = "https://justine.lol/cosmopolitan";
     description = "Your build-once run-anywhere c library";
     license = lib.licenses.isc;
     teams = [ lib.teams.cosmopolitan ];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 24c056e43231..6e69f29c6e1d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7927,7 +7927,9 @@ with pkgs;
     protobuf = protobuf_21;
   };
 
-  inherit (cosmopolitan) cosmocc;
+  cogl = callPackage ../development/libraries/cogl {
+    inherit (darwin.apple_sdk.frameworks) OpenGL;
+  };
 
   ctranslate2 = callPackage ../development/libraries/ctranslate2 rec {
     stdenv = if withCUDA then gcc11Stdenv else pkgs.stdenv;
