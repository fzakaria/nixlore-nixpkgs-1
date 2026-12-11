From: "Perchun Pak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] vimPlugins.nvim-treesitter-legacy: drop
Date: Fri, 11 Dec 2026 17:36:40 +0000
Message-ID: <600928.patch.625eda2f99b8@nixpkgs.nixlore.dev>
In-Reply-To: <600928@nixpkgs.nixlore.dev>
References: <600928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600928/commits/625eda2f99b834bc0be9d05395f4533000c27ab8
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/neovim.section.md    | 19 ---------
 doc/release-notes/rl-2705.section.md          |  2 +
 .../editors/vim/plugins/aliases.nix           |  1 +
 .../nvim-treesitter-legacy/default.nix        | 13 ------
 .../nvim-treesitter-legacy/overrides.nix      | 41 -------------------
 .../editors/vim/plugins/overrides.nix         | 17 +-------
 .../editors/vim/plugins/utils/vim-utils.nix   | 10 -----
 7 files changed, 5 insertions(+), 98 deletions(-)
 delete mode 100644 pkgs/applications/editors/vim/plugins/non-generated/nvim-treesitter-legacy/default.nix
 delete mode 100644 pkgs/applications/editors/vim/plugins/nvim-treesitter-legacy/overrides.nix

diff --git a/doc/languages-frameworks/neovim.section.md b/doc/languages-frameworks/neovim.section.md
index 72418205add6..e333f2f2f986 100644
--- a/doc/languages-frameworks/neovim.section.md
+++ b/doc/languages-frameworks/neovim.section.md
@@ -352,25 +352,6 @@ To add grammars as a plugin dependency, add an [override](https://github.com/Nix
 }
 ```
 
-If a plugin actually does depend on the `nvim-treesitter` legacy module API, you can add
-`nvim-treesitter-legacy` as a dependency:
-
-```nix
-{
-  foo-legacy-nvim = super.foo-legacy-nvim.overrideAttrs {
-    dependencies = with self; [
-      nvim-treesitter-legacy
-      nvim-treesitter-parsers.nix
-    ];
-  };
-}
-```
-
-::: {.caution}
-`nvim-treesitter-legacy` exists for the purpose of easing transition and will be removed in 26.11.
-If a Neovim configuration contains both `nvim-treesitter` and `nvim-treesitter-legacy`, it will fail to evaluate.
-:::
-
 ## Testing Neovim plugins {#testing-neovim-plugins}
 
 ### neovimRequireCheck {#testing-neovim-plugins-neovim-require-check}
diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index f3f279c07725..1b1c2041eac5 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -43,6 +43,8 @@
 
   See the [upstream changelog](https://github.com/aws/NitroTPM-Tools/blob/v2.0.0/CHANGELOG.md) for details.
 
+- `vimPlugins.nvim-treesitter-legacy` has been dropped, as the rewrite (`vimPlugins.nvim-treesitter`) has replaced it.
+
 - `buildDartApplication` and `buildFlutterApplication` now enable `strictDeps` and `structuredAttrs` by default.
   The `extraWrapProgramArgs` argument now expects a list rather than a string.
 
diff --git a/pkgs/applications/editors/vim/plugins/aliases.nix b/pkgs/applications/editors/vim/plugins/aliases.nix
index 4716c58abb49..c1529a377f14 100644
--- a/pkgs/applications/editors/vim/plugins/aliases.nix
+++ b/pkgs/applications/editors/vim/plugins/aliases.nix
@@ -57,6 +57,7 @@ mapAliases (
     nvim-FeMaco-lua = throw "'vimPlugins.nvim-FeMaco-lua' has been removed because it was not updated for the new rewrite of nvim-treesitter"; # Added 2026-12-11
     nvim-gps = throw "'vimPlugins.nvim-gps' has been archived since 2022. Use nvim-navic instead."; # Added 2025-12-18
     nvim-lsp-ts-utils = throw "'vimPlugins.nvim-lsp-ts-utils' has been removed: upstream deleted repository"; # Added 2026-06-15
+    nvim-treesitter-legacy = throw "'vimPlugins.nvim-treesitter-legacy' has been removed because it was rewritten, use 'vimPlugins.nvim-treesitter' instead"; # Added 2026-12-11
     nvim-treesitter-pairs = throw "'vimPlugins.nvim-treesitter-pairs' has been removed because it was not updated for the new rewrite of nvim-treesitter"; # Added 2026-12-11
     nvim-treesitter-pyfold = throw "'vimPlugins.nvim-treesitter-pyfold' has been removed because it was not updated for the new rewrite of nvim-treesitter"; # Added 2026-12-11
     nvim-treesitter-refactor = throw "'vimPlugins.nvim-treesitter-refactor' has been removed because it was not updated for the new rewrite of nvim-treesitter"; # Added 2026-12-11
diff --git a/pkgs/applications/editors/vim/plugins/non-generated/nvim-treesitter-legacy/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/nvim-treesitter-legacy/default.nix
deleted file mode 100644
index 7a75ec5562b6..000000000000
--- a/pkgs/applications/editors/vim/plugins/non-generated/nvim-treesitter-legacy/default.nix
+++ /dev/null
@@ -1,13 +0,0 @@
-{ vimUtils, fetchFromGitHub }:
-vimUtils.buildVimPlugin {
-  pname = "nvim-treesitter-legacy";
-  version = "0.10.0-unstable-2025-05-24";
-  src = fetchFromGitHub {
-    owner = "nvim-treesitter";
-    repo = "nvim-treesitter";
-    rev = "42fc28ba918343ebfd5565147a42a26580579482";
-    hash = "sha256-CVs9FTdg3oKtRjz2YqwkMr0W5qYLGfVyxyhE3qnGYbI=";
-  };
-  meta.homepage = "https://github.com/nvim-treesitter/nvim-treesitter/";
-  meta.hydraPlatforms = [ ];
-}
diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter-legacy/overrides.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter-legacy/overrides.nix
deleted file mode 100644
index f253674c27ec..000000000000
--- a/pkgs/applications/editors/vim/plugins/nvim-treesitter-legacy/overrides.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{ lib }:
-self: super:
-let
-  inherit (self) nvim-treesitter;
-
-  withPlugins =
-    f:
-    let
-      from-main = self.nvim-treesitter.withPlugins f;
-    in
-    self.nvim-treesitter-legacy.overrideAttrs {
-      passthru = { inherit (from-main) dependencies; };
-    };
-
-  withAllGrammars = withPlugins (_: nvim-treesitter.allGrammars);
-in
-
-{
-  postPatch = ''
-    rm -r parser
-  '';
-
-  passthru = (super.nvim-treesitter-legacy.passthru or { }) // {
-    inherit (nvim-treesitter)
-      builtGrammars
-      allGrammars
-      grammarToPlugin
-      grammarPlugins
-      parsers
-      ;
-    inherit
-      withPlugins
-      withAllGrammars
-      ;
-  };
-
-  meta = super.nvim-treesitter-legacy.meta or { } // {
-    license = lib.licenses.asl20;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index be3ff5a274d8..f7a5595e85f5 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -1,7 +1,6 @@
 {
   lib,
   stdenv,
-  config,
   # nixpkgs functions
   buildGoModule,
   callPackage,
@@ -3602,18 +3601,6 @@ assertNoAdditions {
     callPackage ./nvim-treesitter/overrides.nix { } self super
   );
 
-  # TODO: raise warning at 26.05; drop at 26.11
-  nvim-treesitter-legacy =
-    let
-      drv = super.nvim-treesitter-legacy.overrideAttrs (
-        callPackage ./nvim-treesitter-legacy/overrides.nix { } self super
-      );
-    in
-    if config.allowAliases then
-      lib.warnOnInstantiate "nvim-treesitter-legacy is deprecated, please migrate to the new version. This will become an error in 26.11" drv
-    else
-      drv;
-
   nvim-treesitter-textobjects = super.nvim-treesitter-textobjects.overrideAttrs {
     dependencies = [ self.nvim-treesitter ];
   };
@@ -3954,7 +3941,7 @@ assertNoAdditions {
       # submodules, so drop the now-dangling vendored linter symlinks.
       rm -f \
         pymode/libs/appdirs.py \
-        pymode/libs/astroid \
+        pymode/libs/asteroid \
         pymode/libs/mccabe.py \
         pymode/libs/pycodestyle.py \
         pymode/libs/pydocstyle \
@@ -4268,7 +4255,7 @@ assertNoAdditions {
     meta = old.meta // {
       license = lib.licenses.gpl3Only;
       maintainers = old.meta.maintainers or [ ] ++ [
-        lib.maintainers.sinics
+        lib.maintainers.cynics
       ];
     };
   });
diff --git a/pkgs/applications/editors/vim/plugins/utils/vim-utils.nix b/pkgs/applications/editors/vim/plugins/utils/vim-utils.nix
index 5fcdc8f18f4d..76f8aeda83cb 100644
--- a/pkgs/applications/editors/vim/plugins/utils/vim-utils.nix
+++ b/pkgs/applications/editors/vim/plugins/utils/vim-utils.nix
@@ -219,8 +219,6 @@ let
             paths = allGrammars;
           };
 
-          allAndOptPluginNames = map (plugin: plugin.pname or null) (allPlugins ++ opt);
-
           packdirStart = vimFarm "pack/${packageName}/start" "packdir-start" (
             if allGrammars != [ ] then allPlugins ++ [ allGrammarsSymlinked ] else allPlugins
           );
@@ -234,14 +232,6 @@ let
             ln -s ${python3Env}/${python3Env.sitePackages} $out/pack/${packageName}/start/__python3_dependencies/python3
           '';
         in
-
-        assert
-          (
-            builtins.elem "nvim-treesitter" allAndOptPluginNames
-            && builtins.elem "nvim-treesitter-legacy" allAndOptPluginNames
-          )
-          -> throw "You cannot include two different versions of nvim-treesitter, perhaps you included a legacy plugin together with a new one?";
-
         [
           packdirStart
           packdirOpt
