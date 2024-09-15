From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] pkgsStatic.haskellPackages: run checks by default
Date: Sun, 15 Sep 2024 16:02:40 +0000
Message-ID: <342094.patch.30a27a0d2736@nixpkgs.nixlore.dev>
In-Reply-To: <342094@nixpkgs.nixlore.dev>
References: <342094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342094/commits/30a27a0d273639bf219aafd602b0a491f4166cbd
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default for doCheck is meant to disable tests, when they can't be
executed in cross environments. However, pkgsStatic and some other
package sets are technically implemented as cross, even though the
binaries can be executed just fine. Using canExecute is a much better
check for this, thus enabling tests on pkgsStatic by default.
---
 pkgs/development/haskell-modules/generic-builder.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index 8b24fbe3ebd7..cf4d855c8f89 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -43,7 +43,7 @@ in
 , buildFlags ? []
 , haddockFlags ? []
 , description ? null
-, doCheck ? !isCross
+, doCheck ? stdenv.buildPlatform.canExecute stdenv.hostPlatform
 , doBenchmark ? false
 , doHoogle ? true
 , doHaddockQuickjump ? doHoogle
