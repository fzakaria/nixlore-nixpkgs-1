From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/49] haskellPackages.persistent-sqlite: enable tests
Date: Tue, 11 Feb 2025 20:13:37 +0000
Message-ID: <381264.patch.b8dc38394d43@nixpkgs.nixlore.dev>
In-Reply-To: <381264@nixpkgs.nixlore.dev>
References: <381264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381264/commits/b8dc38394d436fe773306c111fb4bfe0e5ac3437
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Issue closed.
---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index c75b46acaf77..8d0653946037 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1502,10 +1502,6 @@ self: super: {
       # https://github.com/NixOS/nixpkgs/issues/198495
       (dontCheckIf (!pkgs.postgresql.doCheck) super.persistent-postgresql);
 
-  # Test suite requires a later version of persistent-test which depends on persistent 2.14
-  # https://github.com/commercialhaskell/stackage/issues/6884
-  persistent-sqlite = dontCheck super.persistent-sqlite;
-
   # Needs matching lsp-types
   lsp_2_4_0_0 = super.lsp_2_4_0_0.override {
     lsp-types = self.lsp-types_2_1_1_0;
