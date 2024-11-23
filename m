From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swiftpm2nix: fix prefetch regression by downgrading nix
Date: Sat, 23 Nov 2024 08:50:32 +0000
Message-ID: <358352.patch.11f90295a682@nixpkgs.nixlore.dev>
In-Reply-To: <358352@nixpkgs.nixlore.dev>
References: <358352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358352/commits/11f90295a6822c1c1eefc3ad69a7dcc125b78b8e
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ref: https://github.com/NixOS/nix/issues/11681
---
 .../compilers/swift/swiftpm2nix/default.nix   | 21 +++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/swift/swiftpm2nix/default.nix b/pkgs/development/compilers/swift/swiftpm2nix/default.nix
index 26713860e198..96d1490e8630 100644
--- a/pkgs/development/compilers/swift/swiftpm2nix/default.nix
+++ b/pkgs/development/compilers/swift/swiftpm2nix/default.nix
@@ -1,5 +1,17 @@
-{ lib, stdenv, callPackage, makeWrapper, jq, nix-prefetch-git }:
+{
+  lib,
+  stdenv,
+  callPackage,
+  makeWrapper,
+  jq,
+  nix-prefetch-git,
+  nixVersions,
+}:
 
+let
+  # https://github.com/NixOS/nix/issues/11681
+  nix-prefetch-git' = nix-prefetch-git.override { nix = nixVersions.nix_2_19; };
+in
 stdenv.mkDerivation {
   name = "swiftpm2nix";
 
@@ -10,7 +22,12 @@ stdenv.mkDerivation {
   installPhase = ''
     install -vD ${./swiftpm2nix.sh} $out/bin/swiftpm2nix
     wrapProgram $out/bin/$name \
-      --prefix PATH : ${lib.makeBinPath [ jq nix-prefetch-git ]} \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          jq
+          nix-prefetch-git'
+        ]
+      } \
   '';
 
   preferLocalBuild = true;
