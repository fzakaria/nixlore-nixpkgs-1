From: "Perchun Pak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] vimPlugins.nvim-treesitter-textsubjects: drop
Date: Fri, 11 Dec 2026 17:36:39 +0000
Message-ID: <600928.patch.bcce93f046e6@nixpkgs.nixlore.dev>
In-Reply-To: <600928@nixpkgs.nixlore.dev>
References: <600928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600928/commits/bcce93f046e6dbe927ccd1314764e941cca90ac7
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does not support new nvim-treesitter
---
 pkgs/applications/editors/vim/plugins/aliases.nix  |  1 +
 .../applications/editors/vim/plugins/generated.nix | 14 --------------
 .../applications/editors/vim/plugins/overrides.nix |  4 ----
 .../editors/vim/plugins/vim-plugin-names           |  1 -
 4 files changed, 1 insertion(+), 19 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/aliases.nix b/pkgs/applications/editors/vim/plugins/aliases.nix
index ed945ba53c40..4716c58abb49 100644
--- a/pkgs/applications/editors/vim/plugins/aliases.nix
+++ b/pkgs/applications/editors/vim/plugins/aliases.nix
@@ -62,6 +62,7 @@ mapAliases (
     nvim-treesitter-refactor = throw "'vimPlugins.nvim-treesitter-refactor' has been removed because it was not updated for the new rewrite of nvim-treesitter"; # Added 2026-12-11
     nvim-treesitter-sexp = throw "'vimPlugins.nvim-treesitter-sexp' has been removed because it was not updated for the new rewrite of nvim-treesitter"; # Added 2026-12-11
     nvim-treesitter-textobjects-legacy = throw "'vimPlugins.nvim-treesitter-textobjects-legacy' has been removed because it was not updated for the new rewrite of nvim-treesitter"; # Added 2026-12-11
+    nvim-treesitter-textsubjects = throw "'vimPlugins.nvim-treesitter-textsubjects' has been removed because it was not updated for the new rewrite of nvim-treesitter"; # Added 2026-12-11
     nvim-ts-rainbow = throw "'vimPlugins.nvim-ts-rainbow' has been deprecated: Use rainbow-delimiters-nvim"; # Added 2023-11-30
     nvim-ts-rainbow2 = throw "'vimPlugins.nvim-ts-rainbow2' has been deprecated: Use rainbow-delimiters-nvim"; # Added 2023-11-30
     peskcolor-vim = throw "'vimPlugins.peskcolor-vim' has been removed: abandoned by upstream"; # Added 2024-08-23
diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 2300ab5ad021..13236fde9466 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -14097,20 +14097,6 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
-  nvim-treesitter-textsubjects = buildVimPlugin {
-    pname = "nvim-treesitter-textsubjects";
-    version = "0-unstable-2025-08-14";
-    src = fetchFromGitHub {
-      owner = "RRethy";
-      repo = "nvim-treesitter-textsubjects";
-      rev = "9e3edd38e44c8f3af5634c5e30a33ebd79227f11";
-      hash = "sha256-drFqgzbg1FY7h6ie01GJ9nvppkjd3LG5yyhYKtL54xY=";
-    };
-    meta.homepage = "https://github.com/RRethy/nvim-treesitter-textsubjects/";
-    meta.license = getLicenseFromSpdxId "Apache-2.0";
-    meta.hydraPlatforms = [ ];
-  };
-
   nvim-trevJ-lua = buildVimPlugin {
     pname = "nvim-trevJ.lua";
     version = "0-unstable-2025-07-21";
diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index ee42aa9b96c1..be3ff5a274d8 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -3618,10 +3618,6 @@ assertNoAdditions {
     dependencies = [ self.nvim-treesitter ];
   };
 
-  nvim-treesitter-textsubjects = super.nvim-treesitter-textsubjects.overrideAttrs {
-    dependencies = [ self.nvim-treesitter-legacy ];
-  };
-
   nvim-ufo = super.nvim-ufo.overrideAttrs {
     dependencies = [ self.promise-async ];
   };
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 4dbfd9dfd7a5..f8e98c88e2d4 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -1005,7 +1005,6 @@ https://github.com/nvim-treesitter/nvim-treesitter-context/,,
 https://github.com/RRethy/nvim-treesitter-endwise/,,
 https://github.com/nvim-treesitter/nvim-treesitter-locals/,,
 https://github.com/nvim-treesitter/nvim-treesitter-textobjects/,main,
-https://github.com/RRethy/nvim-treesitter-textsubjects/,,
 https://github.com/AckslD/nvim-trevJ.lua/,,
 https://github.com/windwp/nvim-ts-autotag/,,
 https://github.com/joosepalviste/nvim-ts-context-commentstring/,,
