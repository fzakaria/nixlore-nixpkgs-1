From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskell.lib.linkWithGold: remove
Date: Fri, 04 Dec 2026 21:12:01 +0000
Message-ID: <597660.patch.e80d8a20f431@nixpkgs.nixlore.dev>
In-Reply-To: <597660@nixpkgs.nixlore.dev>
References: <597660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597660/commits/e80d8a20f431415d024a4d5f4bffa5074e2e729e
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gold is no longer part of binutils, so linkWithGold can only produce
link failures. Turn the deprecation warning into an eval error.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 doc/release-notes/rl-2705.section.md             | 2 +-
 pkgs/development/haskell-modules/lib/compose.nix | 8 +-------
 pkgs/development/haskell-modules/lib/default.nix | 1 -
 3 files changed, 2 insertions(+), 9 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 334a7c7b32ae..a4b83952c98a 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -60,7 +60,7 @@
 - `binutils` no longer includes the gold linker (`ld.gold`), which has been deprecated since binutils 2.44.
   Packages that previously used `ld.gold` should migrate to the default linker (`ld.bfd`), or another linker such as `lld` or `mold`.
   The `dwp` tool, which is part of gold, is gone as well; `llvm-dwp` from `llvmPackages.llvm` can be used instead.
-  The `enableGold` and `enableGoldDefault` arguments of `binutils-unwrapped`, the `"gold"` value of `stdenv.hostPlatform.linker`, and `stdenvAdapters.useGoldLinker` have been removed.
+  The `enableGold` and `enableGoldDefault` arguments of `binutils-unwrapped`, the `"gold"` value of `stdenv.hostPlatform.linker`, `stdenvAdapters.useGoldLinker` and `haskell.lib.linkWithGold` have been removed.
   `binutils_nogold` is now a deprecated alias of `binutils`.
 
 - `perlPackages.buildPerlPackage` and `perlPackages.buildPerlModule` now enable `strictDeps` and `__structuredAttrs` by default.
diff --git a/pkgs/development/haskell-modules/lib/compose.nix b/pkgs/development/haskell-modules/lib/compose.nix
index 29884c3fc638..e61f0ea99365 100644
--- a/pkgs/development/haskell-modules/lib/compose.nix
+++ b/pkgs/development/haskell-modules/lib/compose.nix
@@ -445,13 +445,7 @@ rec {
       '';
     });
 
-  /*
-    Use the gold linker. Deprecated: gold is deprecated in GNU binutils and
-    will be removed from Nixpkgs. GHC uses ld.bfd by default.
-  */
-  linkWithGold = lib.warn "haskell.lib.linkWithGold is deprecated, since the gold linker is deprecated in GNU binutils and will be removed from Nixpkgs. Drop the call to use GHC's default linker." (
-    appendConfigureFlag "--ghc-option=-optl-fuse-ld=gold --ld-option=-fuse-ld=gold --with-ld=ld.gold"
-  );
+  linkWithGold = throw "haskell.lib.linkWithGold has been removed, since the gold linker has been removed from GNU binutils in Nixpkgs. Drop the call to use GHC's default linker."; # Added 2026-12-03
 
   /*
     link executables statically against haskell libs to reduce
diff --git a/pkgs/development/haskell-modules/lib/default.nix b/pkgs/development/haskell-modules/lib/default.nix
index 08f4f5554d01..f69821918adc 100644
--- a/pkgs/development/haskell-modules/lib/default.nix
+++ b/pkgs/development/haskell-modules/lib/default.nix
@@ -263,7 +263,6 @@ rec {
   */
   documentationTarball = compose.documentationTarball;
 
-  # Use the gold linker. Deprecated, see `haskell.lib.compose.linkWithGold`.
   linkWithGold = compose.linkWithGold;
 
   /*
