From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/49] haskellPackages.cabal-install-parsers: remove jailbreak
Date: Tue, 11 Feb 2025 20:13:35 +0000
Message-ID: <381264.patch.364756cd1f2a@nixpkgs.nixlore.dev>
In-Reply-To: <381264@nixpkgs.nixlore.dev>
References: <381264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381264/commits/364756cd1f2a9147591db8189bd42999dd3a8499
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have aeson 2.2.3.0 now.
---
 pkgs/development/haskell-modules/configuration-common.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index fde7ea3c8af3..6e9c29b82bf0 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1474,11 +1474,9 @@ self: super: {
 
   # The test suite depends on an impure cabal-install installation in
   # $HOME, which we don't have in our build sandbox.
-  # 2022-08-31: Jailbreak is done to allow aeson 2.0.*:
-  # https://github.com/haskell-CI/haskell-ci/commit/6ad0d5d701cbe101013335d597acaf5feadd3ab9#r82681900
-  cabal-install-parsers = doJailbreak (dontCheck (super.cabal-install-parsers.override {
+  cabal-install-parsers = dontCheck (super.cabal-install-parsers.override {
     Cabal-syntax = self.Cabal-syntax_3_10_3_0;
-  }));
+  });
 
   # Test suite requires database
   persistent-mysql = dontCheck super.persistent-mysql;
