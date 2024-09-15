From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] pkgsStatic.haskellPackages.interpolate: disable checks
Date: Sun, 15 Sep 2024 16:02:44 +0000
Message-ID: <342094.patch.7a63cb974632@nixpkgs.nixlore.dev>
In-Reply-To: <342094@nixpkgs.nixlore.dev>
References: <342094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342094/commits/7a63cb974632178a89317d8d048faff41d0bd46a
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 3dcb8d4e2c80..a8145728df5e 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2284,6 +2284,14 @@ self: super: {
   #  {-# OPTIONS_GHC -fforce-recomp -F -pgmF hspec-discover #-}
   infer-license = dontCheckIf pkgs.stdenv.hostPlatform.isStatic super.infer-license;
 
+  # Fails to build in pkgsStatic with:
+  #  Building test suite 'spec' for interpolate-0.2.1..
+  #  ghc: could not execute: hspec-discover
+  #
+  # Because of this in Spec.hs:
+  #  {-# OPTIONS_GHC -F -pgmF hspec-discover #-}
+  interpolate = dontCheckIf pkgs.stdenv.hostPlatform.isStatic super.interpolate;
+
   # BSON defaults to requiring network instead of network-bsd which is
   # required nowadays: https://github.com/mongodb-haskell/bson/issues/26
   bson = appendConfigureFlag "-f-_old_network" (super.bson.override {
