From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] haskellPackages.postgresql-libpq: don't shuffle library*Depends
Date: Sun, 05 Jan 2025 17:20:17 +0000
Message-ID: <371195.patch.ea69656b57c6@nixpkgs.nixlore.dev>
In-Reply-To: <371195@nixpkgs.nixlore.dev>
References: <371195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371195/commits/ea69656b57c6acab7601083d32604beca2497ec5
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This approach no longer works as the latest version of postgresql-libpq
discovers its dependencies via conditionally included dependencies. This
mechanism doesn't work in nixpkgs at the moment, so we'll have to look
into that.

For now, we can remove the shuffling of dependencies which now causes an
evaluation error since librarySystemDepends is unset.
---
 pkgs/development/haskell-modules/configuration-nix.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 79a16236bfd5..14418de2ede9 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -1473,9 +1473,6 @@ self: super: builtins.intersectAttrs super {
   postgresql-libpq = overrideCabal (drv: {
     # Using use-pkg-config flag, because pg_config won't work when cross-compiling.
     configureFlags = drv.configureFlags or [] ++ [ "-fuse-pkg-config" ];
-    # Move postgresql from SystemDepends to PkgconfigDepends
-    libraryPkgconfigDepends = drv.librarySystemDepends;
-    librarySystemDepends = [];
   }) super.postgresql-libpq;
 
   # Test failure is related to a GHC implementation detail of primitives and doesn't
