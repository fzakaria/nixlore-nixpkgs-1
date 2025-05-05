From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/54] haskell-modules/configuration-{common,nix}: add comment about arbitrary insert position to avoid merge conflicts
Date: Mon, 05 May 2025 12:40:32 +0000
Message-ID: <404362.patch.c51d1cd7b5c7@nixpkgs.nixlore.dev>
In-Reply-To: <404362@nixpkgs.nixlore.dev>
References: <404362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404362/commits/c51d1cd7b5c71bf6b7e198e09771945e2d813234
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 1 +
 pkgs/development/haskell-modules/configuration-nix.nix    | 2 ++
 2 files changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 73934ef3f22d..24b5e570ba3d 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -18,6 +18,7 @@ in
 
 with haskellLib;
 
+# To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead.
 self: super:
 {
   # Hackage's accelerate is from 2020 and incomptible with our GHC.
diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index eeb4817abe8b..18765ffd11a8 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -44,6 +44,8 @@ with haskellLib;
 #
 # To avoid this, we use `intersectAttrs` here so we never add packages that are not present
 # in the parent package set (`super`).
+
+# To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead.
 self: super:
 builtins.intersectAttrs super {
 
