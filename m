From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] various: replace substituteAll with replaceVars
Date: Sun, 26 Jan 2025 15:52:45 +0000
Message-ID: <377017.patch.a8f509677f4a@nixpkgs.nixlore.dev>
In-Reply-To: <377017@nixpkgs.nixlore.dev>
References: <377017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377017/commits/a8f509677f4a392d75b21b72de4bc74d52b177fb
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some easy ones.
---
 pkgs/build-support/buildenv/builder.pl              | 2 --
 pkgs/build-support/buildenv/default.nix             | 5 ++---
 pkgs/development/python-modules/psycopg/default.nix | 5 ++---
 pkgs/development/python-modules/pypass/default.nix  | 5 ++---
 pkgs/servers/sql/postgresql/generic.nix             | 5 ++---
 5 files changed, 8 insertions(+), 14 deletions(-)

diff --git a/pkgs/build-support/buildenv/builder.pl b/pkgs/build-support/buildenv/builder.pl
index d416ff58e2cb..76606716d808 100755
--- a/pkgs/build-support/buildenv/builder.pl
+++ b/pkgs/build-support/buildenv/builder.pl
@@ -1,5 +1,3 @@
-#! @perl@ -w
-
 use strict;
 use feature 'signatures';
 use Cwd 'abs_path';
diff --git a/pkgs/build-support/buildenv/default.nix b/pkgs/build-support/buildenv/default.nix
index df5bce5feed4..6aaa59df0642 100644
--- a/pkgs/build-support/buildenv/default.nix
+++ b/pkgs/build-support/buildenv/default.nix
@@ -5,13 +5,12 @@
   buildPackages,
   runCommand,
   lib,
-  substituteAll,
+  replaceVars,
   writeClosure,
 }:
 
 let
-  builder = substituteAll {
-    src = ./builder.pl;
+  builder = replaceVars ./builder.pl {
     inherit (builtins) storeDir;
   };
 in
diff --git a/pkgs/development/python-modules/psycopg/default.nix b/pkgs/development/python-modules/psycopg/default.nix
index b25dd7e325e5..25436138ff8f 100644
--- a/pkgs/development/python-modules/psycopg/default.nix
+++ b/pkgs/development/python-modules/psycopg/default.nix
@@ -5,7 +5,7 @@
   fetchFromGitHub,
   fetchurl,
   pythonOlder,
-  substituteAll,
+  replaceVars,
 
   # build
   libpq,
@@ -45,8 +45,7 @@ let
   };
 
   patches = [
-    (substituteAll {
-      src = ./ctypes.patch;
+    (replaceVars ./ctypes.patch {
       libpq = "${libpq}/lib/libpq${stdenv.hostPlatform.extensions.sharedLibrary}";
       libc = "${stdenv.cc.libc}/lib/libc.so.6";
     })
diff --git a/pkgs/development/python-modules/pypass/default.nix b/pkgs/development/python-modules/pypass/default.nix
index d1581e898547..ee73ddc09ec4 100644
--- a/pkgs/development/python-modules/pypass/default.nix
+++ b/pkgs/development/python-modules/pypass/default.nix
@@ -13,7 +13,7 @@
   pythonAtLeast,
   pytestCheckHook,
   setuptools,
-  substituteAll,
+  replaceVars,
   tree,
   xclip,
 }:
@@ -32,8 +32,7 @@ buildPythonPackage rec {
 
   # Set absolute nix store paths to the executables that pypass uses
   patches = [
-    (substituteAll {
-      src = ./mark-executables.patch;
+    (replaceVars ./mark-executables.patch {
       git_exec = "${gitMinimal}/bin/git";
       grep_exec = "${gnugrep}/bin/grep";
       gpg_exec = "${gnupg}/bin/gpg2";
diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
index 1ea97c93f425..00b9f0e15ce1 100644
--- a/pkgs/servers/sql/postgresql/generic.nix
+++ b/pkgs/servers/sql/postgresql/generic.nix
@@ -7,7 +7,7 @@ let
       fetchpatch,
       fetchurl,
       lib,
-      substituteAll,
+      replaceVars,
       writeShellScriptBin,
 
       # source specification
@@ -304,8 +304,7 @@ let
             hash = "sha256-EQJkDR0eb7QWCjyMzXMn+Vbcwx3MMdC83oN7XSVJP0U=";
           })
 
-          (substituteAll {
-            src = ./patches/locale-binary-path.patch;
+          (replaceVars ./patches/locale-binary-path.patch {
             locale = "${
               if stdenv.hostPlatform.isDarwin then darwin.adv_cmds else lib.getBin stdenv.cc.libc
             }/bin/locale";
