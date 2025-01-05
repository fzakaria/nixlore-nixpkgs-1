From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] pandoc_3_6: remove at 3.6
Date: Sun, 05 Jan 2025 17:20:11 +0000
Message-ID: <371195.patch.9aa055262ef5@nixpkgs.nixlore.dev>
In-Reply-To: <371195@nixpkgs.nixlore.dev>
References: <371195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371195/commits/9aa055262ef511789c3eff606e23af584d362119
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stackage LTS 23 ships 3.6 as the default version. Note that adding this
attribute probably was not a great idea since it was never going to stay
around consistently.

Rather than repeating this situation, we should implement
https://github.com/NixOS/nixpkgs/issues/190542 for pandoc, ideally
getting help from e.g. the quarto maintainers. Ideally pkgs.pandoc would
be the latest pandoc.

WARNING: Build is completely untested, this change is mostly guesswork
so that pkgs.pandoc evals again to a point where we can generate the
package map for hackage2nix.
---
 .../haskell-modules/configuration-common.nix  | 31 -------------------
 pkgs/development/libraries/quarto/default.nix |  4 +--
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 2 insertions(+), 35 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 3e0710ce5e67..1c2072be2544 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1962,37 +1962,6 @@ self: super: {
   # compatible with Cabal 3. No upstream repository found so far
   readline = appendPatch ./patches/readline-fix-for-cabal-3.patch super.readline;
 
-  # https://github.com/jgm/pandoc/issues/9589
-  pandoc = assert super.pandoc.version == "3.1.11.1"; lib.pipe super.pandoc
-    [
-      dontCheck
-      (appendPatch
-        (pkgs.fetchpatch {
-          name = "drop-usage-known-bad-actor-cdn.patch";
-          url = "https://github.com/jgm/pandoc/commit/5877ec546df29115163b36de32837f5e08506092.patch";
-          hash = "sha256-2ffdL2dS/hHWBjJcIHbae5OdL/VKlHNKUMDHRy3hqvc=";
-        })
-      )
-    ];
-
-  # Pandoc 3.5 improves the quality of PDF rendering in Quarto >=1.6.30.
-  # https://github.com/NixOS/nixpkgs/pull/349683
-  pandoc-cli_3_6 = super.pandoc-cli_3_6.overrideScope (
-    self: super: {
-      doclayout = self.doclayout_0_5;
-      hslua-module-doclayout = self.hslua-module-doclayout_1_2_0;
-      lpeg = self.lpeg_1_1_0;
-      pandoc = self.pandoc_3_6;
-      pandoc-lua-engine = self.pandoc-lua-engine_0_4;
-      pandoc-server = self.pandoc-server_0_1_0_10;
-      texmath = self.texmath_0_12_8_12;
-      tls = self.tls_2_0_6;
-      toml-parser = self.toml-parser_2_0_1_0;
-      typst = self.typst_0_6_1;
-      typst-symbols = self.typst-symbols_0_1_6;
-    }
-  );
-
   # 2020-12-06: Restrictive upper bounds w.r.t. pandoc-types (https://github.com/owickstrom/pandoc-include-code/issues/27)
   pandoc-include-code = doJailbreak super.pandoc-include-code;
 
diff --git a/pkgs/development/libraries/quarto/default.nix b/pkgs/development/libraries/quarto/default.nix
index 9acf84229207..9539ec8fff31 100644
--- a/pkgs/development/libraries/quarto/default.nix
+++ b/pkgs/development/libraries/quarto/default.nix
@@ -1,6 +1,6 @@
 { stdenv
 , lib
-, pandoc_3_6
+, pandoc
 , typst
 , esbuild
 , deno
@@ -38,7 +38,7 @@ stdenv.mkDerivation (final: {
   preFixup = ''
     wrapProgram $out/bin/quarto \
       --prefix QUARTO_DENO : ${lib.getExe deno} \
-      --prefix QUARTO_PANDOC : ${lib.getExe pandoc_3_6} \
+      --prefix QUARTO_PANDOC : ${lib.getExe pandoc} \
       --prefix QUARTO_ESBUILD : ${lib.getExe esbuild} \
       --prefix QUARTO_DART_SASS : ${lib.getExe dart-sass} \
       --prefix QUARTO_TYPST : ${lib.getExe typst} \
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 08536a2d790d..8c916412797d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4654,8 +4654,6 @@ with pkgs;
 
   pakcs = callPackage ../development/compilers/pakcs { };
 
-  pandoc_3_6 = callPackage ../by-name/pa/pandoc/package.nix { selectPandocCLI = (p: p.pandoc-cli_3_6); };
-
   paperwork = callPackage ../applications/office/paperwork/paperwork-gtk.nix { };
 
   parallel = callPackage ../tools/misc/parallel { };
