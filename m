From: "Nadir Ishiguro" <23151917+nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] yadm: format with nixfmt-rfs-style
Date: Sun, 08 Dec 2024 10:02:55 +0000
Message-ID: <363139.patch.09a632eaa025@nixpkgs.nixlore.dev>
In-Reply-To: <363139@nixpkgs.nixlore.dev>
References: <363139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363139/commits/09a632eaa02508e2357dfa70fba4748619bb578a
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yadm/package.nix | 69 ++++++++++++++++----------------
 1 file changed, 35 insertions(+), 34 deletions(-)

diff --git a/pkgs/by-name/ya/yadm/package.nix b/pkgs/by-name/ya/yadm/package.nix
index 2d6c0c9089af..d9cb99fce0a1 100644
--- a/pkgs/by-name/ya/yadm/package.nix
+++ b/pkgs/by-name/ya/yadm/package.nix
@@ -1,30 +1,31 @@
-{ lib
-, stdenv
-, resholve
-, fetchFromGitHub
-, git
-, bash
-, openssl
-, gawk
-/*
-TODO: yadm can use git-crypt and transcrypt
-but it does so in a way that resholve 0.6.0
-can't yet do anything smart about. It looks
-like these are for interactive use, so the
-main impact should just be that users still
-need both of these packages in their profile
-to support their use in yadm.
-*/
-# , git-crypt
-# , transcrypt
-, j2cli
-, esh
-, gnupg
-, coreutils
-, gnutar
-, installShellFiles
-, runCommand
-, yadm
+{
+  lib,
+  stdenv,
+  resholve,
+  fetchFromGitHub,
+  git,
+  bash,
+  openssl,
+  gawk,
+  /*
+    TODO: yadm can use git-crypt and transcrypt
+    but it does so in a way that resholve 0.6.0
+    can't yet do anything smart about. It looks
+    like these are for interactive use, so the
+    main impact should just be that users still
+    need both of these packages in their profile
+    to support their use in yadm.
+  */
+  # , git-crypt
+  # , transcrypt
+  j2cli,
+  esh,
+  gnupg,
+  coreutils,
+  gnutar,
+  installShellFiles,
+  runCommand,
+  yadm,
 }:
 
 resholve.mkDerivation rec {
@@ -34,10 +35,10 @@ resholve.mkDerivation rec {
   nativeBuildInputs = [ installShellFiles ];
 
   src = fetchFromGitHub {
-    owner  = "TheLocehiliosan";
-    repo   = "yadm";
-    rev    = version;
-    hash   = "sha256-GcuqMlE8oef9+LIqKoCotktU7GcgPBE9CTVrZ8bKhv4=";
+    owner = "TheLocehiliosan";
+    repo = "yadm";
+    rev = version;
+    hash = "sha256-GcuqMlE8oef9+LIqKoCotktU7GcgPBE9CTVrZ8bKhv4=";
   };
 
   dontConfigure = true;
@@ -103,8 +104,8 @@ resholve.mkDerivation rec {
         "$LSB_RELEASE_PROGRAM" = true;
       };
       /*
-      TODO: these should be dropped as fast as they can be dealt
-            with properly in binlore and/or resholve.
+        TODO: these should be dropped as fast as they can be dealt
+              with properly in binlore and/or resholve.
       */
       execer = [
         "cannot:${j2cli}/bin/j2"
@@ -116,7 +117,7 @@ resholve.mkDerivation rec {
   };
 
   passthru.tests = {
-    minimal = runCommand "${pname}-test" {} ''
+    minimal = runCommand "${pname}-test" { } ''
       export HOME=$out
       ${yadm}/bin/yadm init
     '';
