From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/49] haskellPackages.conduit-aeson: remove overrides
Date: Tue, 11 Feb 2025 20:14:01 +0000
Message-ID: <381264.patch.8fb11edd0fb9@nixpkgs.nixlore.dev>
In-Reply-To: <381264@nixpkgs.nixlore.dev>
References: <381264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381264/commits/8fb11edd0fb9d7b7f30638f44699c49ddf29b9e1
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works fine without.
---
 .../haskell-modules/configuration-common.nix          | 11 -----------
 1 file changed, 11 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 2f37048dbe78..0f26d484d9ca 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2385,17 +2385,6 @@ self: super: {
   doctest-parallel = dontCheck super.doctest-parallel;
   clash-prelude = dontCheck super.clash-prelude;
 
-  # Ships a broken Setup.hs
-  # https://github.com/lehins/conduit-aeson/issues/1
-  conduit-aeson = overrideCabal (drv: {
-    postPatch = ''
-      ${drv.postPatch or ""}
-      rm Setup.hs
-    '';
-    # doctest suite uses doctest-parallel which still doesn't work in nixpkgs
-    testTargets = [ "tests" ];
-  }) super.conduit-aeson;
-
   hermes-json = overrideCabal (drv: {
     # Upper bounds are too strict:
     # https://github.com/velveteer/hermes/pull/22
