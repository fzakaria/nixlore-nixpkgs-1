From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] pkgsStatic.haskellPackages.infer-license: disable checks
Date: Sun, 15 Sep 2024 16:02:43 +0000
Message-ID: <342094.patch.67c5c2a15077@nixpkgs.nixlore.dev>
In-Reply-To: <342094@nixpkgs.nixlore.dev>
References: <342094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342094/commits/67c5c2a150770424c4ff478acf95d2be775bd642
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 81d56981e0ca..3dcb8d4e2c80 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2276,6 +2276,14 @@ self: super: {
   #  {-# OPTIONS_GHC -F -pgmF hspec-discover #-}
   unliftio = dontCheckIf pkgs.stdenv.hostPlatform.isStatic super.unliftio;
 
+  # Fails to build in pkgsStatic with:
+  #  Building test suite 'spec' for infer-license-0.2.0..
+  #  ghc: could not execute: hspec-discover
+  #
+  # Because of this in Spec.hs:
+  #  {-# OPTIONS_GHC -fforce-recomp -F -pgmF hspec-discover #-}
+  infer-license = dontCheckIf pkgs.stdenv.hostPlatform.isStatic super.infer-license;
+
   # BSON defaults to requiring network instead of network-bsd which is
   # required nowadays: https://github.com/mongodb-haskell/bson/issues/26
   bson = appendConfigureFlag "-f-_old_network" (super.bson.override {
