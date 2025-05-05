From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/54] haskellPackages.cborg: drop obsolete override
Date: Mon, 05 May 2025 12:40:35 +0000
Message-ID: <404362.patch.9380ece8c77b@nixpkgs.nixlore.dev>
In-Reply-To: <404362@nixpkgs.nixlore.dev>
References: <404362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404362/commits/9380ece8c77bbb74ac95f0cc24473e6bf631c4f6
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 24b5e570ba3d..49e21b9e024d 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2578,9 +2578,7 @@ self: super:
 
   # Overly strict bounds on tasty-quickcheck (test suite) (< 0.11)
   hashable = doJailbreak super.hashable;
-  # https://github.com/well-typed/cborg/issues/340
   cborg = lib.pipe super.cborg [
-    doJailbreak
     # Fix build on 32-bit: https://github.com/well-typed/cborg/pull/322
     (appendPatches (
       lib.optionals pkgs.stdenv.hostPlatform.is32bit [
