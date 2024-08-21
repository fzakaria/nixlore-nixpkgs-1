From: "maralorn" <mail@maralorn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell-modules/generic-builder.nix: add gcc to generated shell
Date: Wed, 21 Aug 2024 15:24:28 +0000
Message-ID: <336343.patch.025cc46ce384@nixpkgs.nixlore.dev>
In-Reply-To: <336343@nixpkgs.nixlore.dev>
References: <336343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336343/commits/025cc46ce38455725b638e0ac4b8e4f394a9c3ef
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #335387
---
 pkgs/development/haskell-modules/generic-builder.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index f59e9fc93c64..23dc5054a854 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, buildPackages, buildHaskellPackages, ghc
-, jailbreak-cabal, hscolour, cpphs, runCommand
+, jailbreak-cabal, hscolour, cpphs, runCommandCC
 , ghcWithHoogle, ghcWithPackages
 , nodejs
 }:
@@ -790,7 +790,7 @@ stdenv.mkDerivation ({
           lib.optionals (!isCross) setupHaskellDepends);
 
         ghcCommandCaps = lib.toUpper ghcCommand';
-      in runCommand name {
+      in runCommandCC name {
         inherit shellHook;
 
         depsBuildBuild = lib.optional isCross ghcEnvForBuild;
