From: "Perchun Pak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] vimPlugins.leap-ast-nvim: drop
Date: Fri, 11 Dec 2026 17:36:29 +0000
Message-ID: <600928.patch.428bddc635b7@nixpkgs.nixlore.dev>
In-Reply-To: <600928@nixpkgs.nixlore.dev>
References: <600928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600928/commits/428bddc635b7b96f2b8b93c1c19a2e94f9fd3ee9
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does not support new nvim-treesitter
---
 pkgs/applications/editors/vim/plugins/aliases.nix  |  1 +
 .../applications/editors/vim/plugins/generated.nix | 14 --------------
 .../applications/editors/vim/plugins/overrides.nix |  7 -------
 .../editors/vim/plugins/vim-plugin-names           |  1 -
 4 files changed, 1 insertion(+), 22 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/aliases.nix b/pkgs/applications/editors/vim/plugins/aliases.nix
index de9fcbe60f2b..351ae9b89c29 100644
--- a/pkgs/applications/editors/vim/plugins/aliases.nix
+++ b/pkgs/applications/editors/vim/plugins/aliases.nix
@@ -48,6 +48,7 @@ mapAliases (
     fruzzy = throw "'vimPlugins.fruzzy' did not update since 2019-10-28 and uses EOL version of Nim"; # Added 2025-11-12
     gleam-vim = throw "'vimPlugins.gleam-vim' has been removed: its code was merged into vim."; # Added 2025-06-10
     inlay-hints-nvim = throw "'vimPlugins.inlay-hints-nvim' has been removed, upstream deleted the repository"; # Added 2026-11-19
+    leap-ast-nvim = throw "'vimPlugins.leap-ast-nvim' has been removed because it was not updated for the new rewrite of nvim-treesitter"; # Added 2026-12-11
     mind-nvim = throw "'vimPlugins.mind-nvim' has been removed: the upstream repository got deleted"; # Added 2026-05-03
     minsnip-nvim = throw "'vimPlugins.minsnip-nvim' has been removed: the upstream repository got deleted"; # Added 2025-08-30
     neuron-nvim = throw "'vimPlugins.neuron-nvim' has been removed: archived repository 2023-02-19"; # Added 2025-09-10
diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 19d07316cd6e..fc934847ecf4 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -8853,20 +8853,6 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
-  leap-ast-nvim = buildVimPlugin {
-    pname = "leap-ast.nvim";
-    version = "0-unstable-2022-10-10";
-    src = fetchFromGitHub {
-      owner = "ggandor";
-      repo = "leap-ast.nvim";
-      rev = "1a21b70505ebb868a1e196c0d63797e1426b53a5";
-      hash = "sha256-6ZbO0ND/JSoJVXSLNCfQzWgXoiUYJut2OGtAcpvPaMk=";
-    };
-    meta.homepage = "https://github.com/ggandor/leap-ast.nvim/";
-    meta.license = getLicenseFromSpdxId "Unlicense";
-    meta.hydraPlatforms = [ ];
-  };
-
   leap-nvim = buildVimPlugin {
     pname = "leap.nvim";
     version = "0-unstable-2026-11-27";
diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 556fa8748105..c6b07f17c637 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -2180,13 +2180,6 @@ assertNoAdditions {
     ];
   };
 
-  leap-ast-nvim = super.leap-ast-nvim.overrideAttrs {
-    dependencies = with self; [
-      leap-nvim
-      nvim-treesitter-legacy
-    ];
-  };
-
   leap-nvim = super.leap-nvim.overrideAttrs (old: {
     meta = old.meta // {
       license = lib.licenses.mit;
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index f4f8e1a9aa6e..52e80b148464 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -630,7 +630,6 @@ https://github.com/kdheepak/lazygit.nvim/,,
 https://github.com/swaits/lazyjj.nvim/,,
 https://github.com/Julian/lean.nvim/,,
 https://github.com/leanprover/lean.vim/,,
-https://github.com/ggandor/leap-ast.nvim/,,
 https://codeberg.org/andyg/leap.nvim/,,
 https://github.com/kawre/leetcode.nvim/,,
 https://github.com/mrjones2014/legendary.nvim/,,
