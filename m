From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] isa-l: fix darwin aarch64 build
Date: Fri, 21 Jun 2024 11:11:12 +0000
Message-ID: <321482.patch.0095aaa5e63a@nixpkgs.nixlore.dev>
In-Reply-To: <321482@nixpkgs.nixlore.dev>
References: <321482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321482/commits/0095aaa5e63a07a83648a7737276b170fb42906d
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apply the upstream patch. The releases don't happen too often.
Enable tests.
---
 pkgs/development/libraries/isa-l/default.nix | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/isa-l/default.nix b/pkgs/development/libraries/isa-l/default.nix
index 9a112fb1c4d9..7c1074888347 100644
--- a/pkgs/development/libraries/isa-l/default.nix
+++ b/pkgs/development/libraries/isa-l/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, autoreconfHook, nasm }:
+{ lib, stdenv, fetchFromGitHub, fetchpatch, autoreconfHook, nasm }:
 
 stdenv.mkDerivation rec {
   pname = "isa-l";
@@ -11,12 +11,26 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-xBBtpjtWyba0DogdLobtuWmiiAHTXMK4oRnjYuTUCNk=";
   };
 
+  patches = [
+    # From https://github.com/intel/isa-l/pull/226
+    (fetchpatch {
+      name = "darwin-aarch64-fold-constant.patch";
+      url = "https://github.com/intel/isa-l/commit/3c784749380f7f167ff7777fd0414f138f9debd5.patch";
+      hash = "sha256-Fctw7xpdfbQySQpjBB8gLe4m1jF6OYmp179dIue2v7c=";
+    })
+  ];
+
   nativeBuildInputs = [ nasm autoreconfHook ];
 
   preConfigure = ''
     export AS=nasm
   '';
 
+  doCheck = true;
+  checkPhase = ''
+    make test
+  '';
+
   meta = with lib; {
     description = "Collection of optimised low-level functions targeting storage applications";
     mainProgram = "igzip";
@@ -24,6 +38,5 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/intel/isa-l";
     maintainers = with maintainers; [ jbedo ];
     platforms = platforms.all;
-    broken = stdenv.isDarwin && stdenv.isAarch64; # does not build on M1 mac (asm/hwcap.h file not found) maybe needs gcc not clang?
   };
 }
