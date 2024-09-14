From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wrapQemuBinfmtP: don't use pkgsStatic
Date: Sat, 14 Sep 2024 09:09:40 +0000
Message-ID: <341779.patch.d6a973321806@nixpkgs.nixlore.dev>
In-Reply-To: <341779@nixpkgs.nixlore.dev>
References: <341779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341779/commits/d6a973321806ee2e9556c8e41a6b0741d6b067f6
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's no reason to bring in a whole cross toolchain just to build a
zero-dependency C program.
---
 pkgs/applications/virtualization/qemu/binfmt-p-wrapper.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/virtualization/qemu/binfmt-p-wrapper.nix b/pkgs/applications/virtualization/qemu/binfmt-p-wrapper.nix
index fada14569299..71aba0a1d616 100644
--- a/pkgs/applications/virtualization/qemu/binfmt-p-wrapper.nix
+++ b/pkgs/applications/virtualization/qemu/binfmt-p-wrapper.nix
@@ -5,11 +5,11 @@
 # The wrapper has to be static so LD_* environment variables
 # cannot affect the execution of the wrapper itself.
 
-{ lib, stdenv, pkgsStatic, enableDebug ? false }:
+{ lib, stdenv, enableDebug ? false }:
 
 name: emulator:
 
-pkgsStatic.stdenv.mkDerivation {
+stdenv.mkDerivation {
   inherit name;
 
   src = ./binfmt-p-wrapper.c;
@@ -17,6 +17,8 @@ pkgsStatic.stdenv.mkDerivation {
   dontUnpack = true;
   dontInstall = true;
 
+  buildInputs = [ stdenv.cc.libc.static or null ];
+
   buildPhase = ''
     runHook preBuild
 
