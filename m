From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/28] haskellPackages.vector: remove jailbreak
Date: Mon, 10 Feb 2025 22:09:59 +0000
Message-ID: <381006.patch.894eda34bb32@nixpkgs.nixlore.dev>
In-Reply-To: <381006@nixpkgs.nixlore.dev>
References: <381006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381006/commits/894eda34bb32bd8a5335f1079ac800a0465769b4
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds fine by now without.
---
 pkgs/development/haskell-modules/configuration-common.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 2ac3ec9f3def..e9a4398a81b2 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -146,8 +146,6 @@ self: super: {
   }) (doJailbreak super.language-haskell-extract);
 
   vector = overrideCabal (old: {
-    # Too strict bounds on doctest which isn't used, but is part of the configuration
-    jailbreak = true;
     # vector-doctest seems to be broken when executed via ./Setup test
     testTarget = lib.concatStringsSep " " [
       "vector-tests-O0"
