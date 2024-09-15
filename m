From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] pkgsStatic.haskellPackages.unliftio: disable checks
Date: Sun, 15 Sep 2024 16:02:42 +0000
Message-ID: <342094.patch.adeb1ea44058@nixpkgs.nixlore.dev>
In-Reply-To: <342094@nixpkgs.nixlore.dev>
References: <342094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342094/commits/adeb1ea44058f53a57d9cc8b5a6049261f1f9fa5
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 0d207082142a..81d56981e0ca 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2268,6 +2268,14 @@ self: super: {
   #  compilation failed
   hashable = dontCheckIf pkgs.stdenv.hostPlatform.isStatic super.hashable;
 
+  # Fails to build in pkgsStatic with:
+  #  Building test suite 'unliftio-spec' for unliftio-0.2.25.0..
+  #  ghc: could not execute: hspec-discover
+  #
+  # Because of this in Spec.hs:
+  #  {-# OPTIONS_GHC -F -pgmF hspec-discover #-}
+  unliftio = dontCheckIf pkgs.stdenv.hostPlatform.isStatic super.unliftio;
+
   # BSON defaults to requiring network instead of network-bsd which is
   # required nowadays: https://github.com/mongodb-haskell/bson/issues/26
   bson = appendConfigureFlag "-f-_old_network" (super.bson.override {
