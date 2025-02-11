From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/49] haskellPackages.matrix-client: remove jailbreak
Date: Tue, 11 Feb 2025 20:13:48 +0000
Message-ID: <381264.patch.460df1c0bb90@nixpkgs.nixlore.dev>
In-Reply-To: <381264@nixpkgs.nixlore.dev>
References: <381264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381264/commits/460df1c0bb901deed3d640f6554c346604d8c25e
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is only a restrictive bound on base64 left, but this is correct,
the build fails with a jailbreak.
---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index ff380acc7c63..af533f8aa0f7 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1992,10 +1992,6 @@ self: super: {
   # https://github.com/obsidiansystems/database-id/issues/1
   database-id-class = doJailbreak super.database-id-class;
 
-  # https://github.com/softwarefactory-project/matrix-client-haskell/issues/36
-  # Restrictive bounds on aeson
-  matrix-client = doJailbreak super.matrix-client;
-
   cabal2nix-unstable = overrideCabal {
     passthru = {
       updateScript = ../../../maintainers/scripts/haskell/update-cabal2nix-unstable.sh;
