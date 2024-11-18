From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] pony-corral: run through nixfmt
Date: Mon, 18 Nov 2024 05:41:00 +0000
Message-ID: <356875.patch.d44481994520@nixpkgs.nixlore.dev>
In-Reply-To: <356875@nixpkgs.nixlore.dev>
References: <356875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356875/commits/d4448199452093ae6ae9cb3c62c4b61eb88d41a4
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 356d7a26263f2128787aa7adea8714deeba422b6)
---
 pkgs/development/compilers/ponyc/pony-corral.nix | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/compilers/ponyc/pony-corral.nix b/pkgs/development/compilers/ponyc/pony-corral.nix
index da95d0fdb8bb..3f52fa1d33d4 100644
--- a/pkgs/development/compilers/ponyc/pony-corral.nix
+++ b/pkgs/development/compilers/ponyc/pony-corral.nix
@@ -1,8 +1,9 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, ponyc
-, nix-update-script
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  ponyc,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -20,7 +21,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ ponyc ];
 
-  installFlags = [ "prefix=${placeholder "out"}" "install" ];
+  installFlags = [
+    "prefix=${placeholder "out"}"
+    "install"
+  ];
 
   passthru.updateScript = nix-update-script { };
 
