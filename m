From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] haskellPackages.cabal-install-parsers: remove Cabal-syntax override
Date: Wed, 02 Apr 2025 00:46:08 +0000
Message-ID: <395339.patch.dc15ca767adb@nixpkgs.nixlore.dev>
In-Reply-To: <395339@nixpkgs.nixlore.dev>
References: <395339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395339/commits/dc15ca767adb358e5d9d2643b1f4b460b2aed738
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This caused cabal-add to indirectly depend on two Cabal-syntax versions
---
 pkgs/development/haskell-modules/configuration-common.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index aa7e4e7ea1e7..babf456d5712 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1400,9 +1400,7 @@ self: super: {
 
   # The test suite depends on an impure cabal-install installation in
   # $HOME, which we don't have in our build sandbox.
-  cabal-install-parsers = dontCheck (super.cabal-install-parsers.override {
-    Cabal-syntax = self.Cabal-syntax_3_10_3_0;
-  });
+  cabal-install-parsers = dontCheck super.cabal-install-parsers;
 
   # Test suite requires database
   persistent-mysql = dontCheck super.persistent-mysql;
