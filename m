From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] containerd: conditionally build manpages
Date: Sun, 17 Nov 2024 01:59:24 +0000
Message-ID: <356618.patch.3f48f68ef056@nixpkgs.nixlore.dev>
In-Reply-To: <356618@nixpkgs.nixlore.dev>
References: <356618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356618/commits/3f48f68ef056e8163334ebb64721282e4a05c188
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An in-tree binary is used to build some manpages, which won't work when
cross compiling unless the buildPlatform can execute code for the
hostPlatform
---
 pkgs/by-name/co/containerd/package.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/co/containerd/package.nix b/pkgs/by-name/co/containerd/package.nix
index 33d9a5f335c0..801243e5bfce 100644
--- a/pkgs/by-name/co/containerd/package.nix
+++ b/pkgs/by-name/co/containerd/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   btrfs-progs,
   buildGoModule,
   fetchFromGitHub,
@@ -9,6 +10,7 @@
   nixosTests,
   util-linux,
   btrfsSupport ? btrfs-progs != null,
+  withMan ? stdenv.buildPlatform.canExecute stdenv.hostPlatform,
 }:
 
 buildGoModule rec {
@@ -18,8 +20,7 @@ buildGoModule rec {
   outputs = [
     "out"
     "doc"
-    "man"
-  ];
+  ] ++ lib.optional withMan "man";
 
   src = fetchFromGitHub {
     owner = "containerd";
@@ -35,9 +36,8 @@ buildGoModule rec {
   strictDeps = true;
 
   nativeBuildInputs = [
-    go-md2man
     util-linux
-  ];
+  ] ++ lib.optional withMan go-md2man;
 
   buildInputs = lib.optional btrfsSupport btrfs-progs;
 
@@ -54,8 +54,7 @@ buildGoModule rec {
   installTargets = [
     "install"
     "install-doc"
-    "install-man"
-  ];
+  ] ++ lib.optional withMan "install-man";
 
   buildPhase = ''
     runHook preBuild
