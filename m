From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.cborg: drop obsolete override
Date: Thu, 01 May 2025 22:00:00 +0000
Message-ID: <403468.patch.b4ca29fad39d@nixpkgs.nixlore.dev>
In-Reply-To: <403468@nixpkgs.nixlore.dev>
References: <403468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403468/commits/b4ca29fad39d98d545203b74d75fabfb7676bbd5
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 97f358c1de24..e3c68272065d 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2601,9 +2601,7 @@ self: super:
 
   # Overly strict bounds on tasty-quickcheck (test suite) (< 0.11)
   hashable = doJailbreak super.hashable;
-  # https://github.com/well-typed/cborg/issues/340
   cborg = lib.pipe super.cborg [
-    doJailbreak
     # Fix build on 32-bit: https://github.com/well-typed/cborg/pull/322
     (appendPatches (
       lib.optionals pkgs.stdenv.hostPlatform.is32bit [
