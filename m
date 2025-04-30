From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "haskell.compiler.*: avoid rebuild on 64-bit for now"
Date: Wed, 30 Apr 2025 13:14:33 +0000
Message-ID: <403050.patch.526c3dc2a1c3@nixpkgs.nixlore.dev>
In-Reply-To: <403050@nixpkgs.nixlore.dev>
References: <403050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403050/commits/526c3dc2a1c3b91c16367072671aeb179d8f7144
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 69b8720db0fa3619269b904554066f9dea346976.
---
 pkgs/development/compilers/ghc/common-hadrian.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
index 2ab984fa6e2e..a78b8a1a90da 100644
--- a/pkgs/development/compilers/ghc/common-hadrian.nix
+++ b/pkgs/development/compilers/ghc/common-hadrian.nix
@@ -284,7 +284,7 @@
       # freeHaskellFunPtr is called with nixpkgs' hardening flags.
       # https://gitlab.haskell.org/ghc/ghc/-/issues/25485
       # https://gitlab.haskell.org/ghc/ghc/-/merge_requests/13599
-      ++ lib.optionals (lib.versionOlder version "9.13" && stdenv.hostPlatform.is32bit) [
+      ++ lib.optionals (lib.versionOlder version "9.13") [
         (fetchpatch {
           name = "ghc-rts-adjustor-fix-i386-stack-overrun.patch";
           url = "https://gitlab.haskell.org/ghc/ghc/-/commit/39bb6e583d64738db51441a556d499aa93a4fc4a.patch";
