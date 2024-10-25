From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/40] haskellPackages.Cabal_3_14_0_0: build against matching Cabal-syntax
Date: Fri, 25 Oct 2024 12:12:39 +0000
Message-ID: <351154.patch.71b09ef3316b@nixpkgs.nixlore.dev>
In-Reply-To: <351154@nixpkgs.nixlore.dev>
References: <351154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351154/commits/71b09ef3316bc0423a906d3960fb5454a753d0ab
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 3 +++
 pkgs/top-level/release-haskell.nix                        | 1 +
 2 files changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 647d96748c7f..969862c387d7 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -36,6 +36,9 @@ self: super: {
     # Use process core package when possible
     process = self.process_1_6_25_0;
   }));
+  Cabal_3_14_0_0 = doDistribute (super.Cabal_3_14_0_0.override {
+    Cabal-syntax = self.Cabal-syntax_3_14_0_0;
+  });
 
   # hackage-security == 0.6.2.6 has a wider support range in theory, but it only
   # makes sense to use the non Stackage version if we want to use Cabal* >= 3.12
diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index d3b8ce555398..7a5a87ccf42e 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -562,6 +562,7 @@ let
       ] released;
       Cabal_3_10_3_0 = released;
       Cabal_3_12_1_0 = released;
+      Cabal_3_14_0_0 = released;
       cabal2nix = lib.subtractLists [
         compilerNames.ghc9101
       ] released;
