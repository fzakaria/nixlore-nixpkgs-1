From: "Perchun Pak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/14] vimPlugins.nvim-FeMaco-lua: drop
Date: Fri, 11 Dec 2026 17:36:33 +0000
Message-ID: <600928.patch.58350ca130f7@nixpkgs.nixlore.dev>
In-Reply-To: <600928@nixpkgs.nixlore.dev>
References: <600928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600928/commits/58350ca130f73a9ac04f226a9210133c2c17b30a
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
index b31952ef9562..ef223830b3af 100644
--- a/pkgs/applications/editors/vim/plugins/aliases.nix
+++ b/pkgs/applications/editors/vim/plugins/aliases.nix
@@ -54,6 +54,7 @@ mapAliases (
     minsnip-nvim = throw "'vimPlugins.minsnip-nvim' has been removed: the upstream repository got deleted"; # Added 2025-08-30
     neuron-nvim = throw "'vimPlugins.neuron-nvim' has been removed: archived repository 2023-02-19"; # Added 2025-09-10
     null-ls-nvim = throw "'vimPlugins.null-ls-nvim' has been removed: upstream deleted repository. Use none-ls-nvim instead."; # Added 2026-06-15
+    nvim-FeMaco-lua = throw "'vimPlugins.nvim-FeMaco-lua' has been removed because it was not updated for the new rewrite of nvim-treesitter"; # Added 2026-12-11
     nvim-gps = throw "'vimPlugins.nvim-gps' has been archived since 2022. Use nvim-navic instead."; # Added 2025-12-18
     nvim-lsp-ts-utils = throw "'vimPlugins.nvim-lsp-ts-utils' has been removed: upstream deleted repository"; # Added 2026-06-15
     nvim-ts-rainbow = throw "'vimPlugins.nvim-ts-rainbow' has been deprecated: Use rainbow-delimiters-nvim"; # Added 2023-11-30
diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 094eaee25218..ebb07408c4a0 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -12563,20 +12563,6 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
-  nvim-FeMaco-lua = buildVimPlugin {
-    pname = "nvim-FeMaco.lua";
-    version = "0-unstable-2024-04-21";
-    src = fetchFromGitHub {
-      owner = "AckslD";
-      repo = "nvim-FeMaco.lua";
-      rev = "96bbf843595dbe865838b3f2484b73557f34700c";
-      hash = "sha256-eDPdCU1ZBoSiMkdreExsW3AzynQjSfFFCbZQ7f+XGFM=";
-    };
-    meta.homepage = "https://github.com/AckslD/nvim-FeMaco.lua/";
-    meta.license = unfree;
-    meta.hydraPlatforms = [ ];
-  };
-
   nvim-ale-diagnostic = buildVimPlugin {
     pname = "nvim-ale-diagnostic";
     version = "0-unstable-2021-11-06";
diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 087501365f4b..5e5db8bf51dd 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -3357,13 +3357,6 @@ assertNoAdditions {
     dependencies = [ self.nvim-dap ];
   };
 
-  nvim-FeMaco-lua = super.nvim-FeMaco-lua.overrideAttrs (old: {
-    dependencies = [ self.nvim-treesitter-legacy ];
-    meta = old.meta // {
-      license = lib.licenses.vim;
-    };
-  });
-
   nvim-fzf-commands = super.nvim-fzf-commands.overrideAttrs {
     dependencies = [ self.nvim-fzf ];
     # Requires global variable setup nvim_fzf_directory
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 30d0124c5cdd..3781fa978734 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -895,7 +895,6 @@ https://github.com/nacro90/numb.nvim/,,
 https://github.com/nvchad/nvchad/,,
 https://github.com/nvchad/ui/,,nvchad-ui
 https://github.com/chrisatmachine/nvcode-color-schemes.vim/,,
-https://github.com/AckslD/nvim-FeMaco.lua/,,
 https://github.com/nathanmsmith/nvim-ale-diagnostic/,,
 https://github.com/mfussenegger/nvim-ansible/,,
 https://github.com/windwp/nvim-autopairs/,,
