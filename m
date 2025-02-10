From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/28] haskellPackages.config-value: remove jailbreak
Date: Mon, 10 Feb 2025 22:10:08 +0000
Message-ID: <381006.patch.62cedbc6fa6d@nixpkgs.nixlore.dev>
In-Reply-To: <381006@nixpkgs.nixlore.dev>
References: <381006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381006/commits/62cedbc6fa6d34967d6d3c0b1d863909ef74930d
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have alex 3.5 by now.
---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 1a848398262d..7d69a325d1a5 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -297,10 +297,6 @@ self: super: {
   # successfully with recent versions of the compiler).
   bin-package-db = null;
 
-  # Unnecessarily requires alex >= 3.3
-  # https://github.com/glguy/config-value/commit/c5558c8258598fab686c259bff510cc1b19a0c50#commitcomment-119514821
-  config-value = doJailbreak super.config-value;
-
   # path-io bound is adjusted in 0.6.1 release
   # https://github.com/tek/hix/commit/019426f6a3db256e4c96558ffe6fa2114e2f19a0
   hix = doJailbreak super.hix;
