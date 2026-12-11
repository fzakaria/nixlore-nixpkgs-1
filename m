From: "Perchun Pak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/14] vimPlugins.nvim-treesitter-textobjects-legacy: drop
Date: Fri, 11 Dec 2026 17:36:38 +0000
Message-ID: <600928.patch.240e76406a2b@nixpkgs.nixlore.dev>
In-Reply-To: <600928@nixpkgs.nixlore.dev>
References: <600928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600928/commits/240e76406a2b40052f6eeccae7222a3d7300e402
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
index 2188bfc59fbd..ed945ba53c40 100644
--- a/pkgs/applications/editors/vim/plugins/aliases.nix
+++ b/pkgs/applications/editors/vim/plugins/aliases.nix
@@ -61,6 +61,7 @@ mapAliases (
     nvim-treesitter-pyfold = throw "'vimPlugins.nvim-treesitter-pyfold' has been removed because it was not updated for the new rewrite of nvim-treesitter"; # Added 2026-12-11
     nvim-treesitter-refactor = throw "'vimPlugins.nvim-treesitter-refactor' has been removed because it was not updated for the new rewrite of nvim-treesitter"; # Added 2026-12-11
     nvim-treesitter-sexp = throw "'vimPlugins.nvim-treesitter-sexp' has been removed because it was not updated for the new rewrite of nvim-treesitter"; # Added 2026-12-11
+    nvim-treesitter-textobjects-legacy = throw "'vimPlugins.nvim-treesitter-textobjects-legacy' has been removed because it was not updated for the new rewrite of nvim-treesitter"; # Added 2026-12-11
     nvim-ts-rainbow = throw "'vimPlugins.nvim-ts-rainbow' has been deprecated: Use rainbow-delimiters-nvim"; # Added 2023-11-30
     nvim-ts-rainbow2 = throw "'vimPlugins.nvim-ts-rainbow2' has been deprecated: Use rainbow-delimiters-nvim"; # Added 2023-11-30
     peskcolor-vim = throw "'vimPlugins.peskcolor-vim' has been removed: abandoned by upstream"; # Added 2024-08-23
diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index e077cd27e480..2300ab5ad021 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -14097,20 +14097,6 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
-  nvim-treesitter-textobjects-legacy = buildVimPlugin {
-    pname = "nvim-treesitter-textobjects-legacy";
-    version = "0-unstable-2025-10-31";
-    src = fetchFromGitHub {
-      owner = "nvim-treesitter";
-      repo = "nvim-treesitter-textobjects";
-      rev = "5ca4aaa6efdcc59be46b95a3e876300cfead05ef";
-      hash = "sha256-lf+AwSu96iKO1vWWU2D7jWHGfjXkbX9R2CX3gMZaD4M=";
-    };
-    meta.homepage = "https://github.com/nvim-treesitter/nvim-treesitter-textobjects/";
-    meta.license = getLicenseFromSpdxId "Apache-2.0";
-    meta.hydraPlatforms = [ ];
-  };
-
   nvim-treesitter-textsubjects = buildVimPlugin {
     pname = "nvim-treesitter-textsubjects";
     version = "0-unstable-2025-08-14";
diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 187352012df8..ee42aa9b96c1 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -3618,10 +3618,6 @@ assertNoAdditions {
     dependencies = [ self.nvim-treesitter ];
   };
 
-  nvim-treesitter-textobjects-legacy = super.nvim-treesitter-textobjects-legacy.overrideAttrs {
-    dependencies = [ self.nvim-treesitter-legacy ];
-  };
-
   nvim-treesitter-textsubjects = super.nvim-treesitter-textsubjects.overrideAttrs {
     dependencies = [ self.nvim-treesitter-legacy ];
   };
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index d96811d8da46..4dbfd9dfd7a5 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -1005,7 +1005,6 @@ https://github.com/nvim-treesitter/nvim-treesitter-context/,,
 https://github.com/RRethy/nvim-treesitter-endwise/,,
 https://github.com/nvim-treesitter/nvim-treesitter-locals/,,
 https://github.com/nvim-treesitter/nvim-treesitter-textobjects/,main,
-https://github.com/nvim-treesitter/nvim-treesitter-textobjects/,master,nvim-treesitter-textobjects-legacy
 https://github.com/RRethy/nvim-treesitter-textsubjects/,,
 https://github.com/AckslD/nvim-trevJ.lua/,,
 https://github.com/windwp/nvim-ts-autotag/,,
