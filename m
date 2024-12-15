From: "Reno Dakota" <paparodeo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] boxes: drop gccStdenv
Date: Sun, 15 Dec 2024 21:48:58 +0000
Message-ID: <365444.patch.769052299885@nixpkgs.nixlore.dev>
In-Reply-To: <365444@nixpkgs.nixlore.dev>
References: <365444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365444/commits/7690522998850db15c5f65cc5314f3a1eb6cbb32
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

boxes compiles and runs fine with clang so no need to pin to gcc
---
 pkgs/by-name/bo/boxes/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bo/boxes/package.nix b/pkgs/by-name/bo/boxes/package.nix
index fcbdaf627789..476eae96fe76 100644
--- a/pkgs/by-name/bo/boxes/package.nix
+++ b/pkgs/by-name/bo/boxes/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  gccStdenv,
+  stdenv,
   fetchFromGitHub,
   bison,
   flex,
@@ -9,7 +9,7 @@
   ncurses,
 }:
 
-gccStdenv.mkDerivation rec {
+stdenv.mkDerivation rec {
   pname = "boxes";
   version = "2.3.1";
 
@@ -43,7 +43,7 @@ gccStdenv.mkDerivation rec {
                 "GLOBALCONF=${placeholder "out"}/share/boxes/boxes-config"
   '';
 
-  makeFlags = [ "CC=${gccStdenv.cc.targetPrefix}cc" ];
+  makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];
 
   installPhase = ''
     install -Dm755 -t $out/bin out/boxes
