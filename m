From: "Perchun Pak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] vimPlugins.markid: drop
Date: Fri, 11 Dec 2026 17:36:30 +0000
Message-ID: <600928.patch.9bab4ab79d5b@nixpkgs.nixlore.dev>
In-Reply-To: <600928@nixpkgs.nixlore.dev>
References: <600928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600928/commits/9bab4ab79d5bd876fde94b472bbbc7baab24bbeb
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
index 351ae9b89c29..b31952ef9562 100644
--- a/pkgs/applications/editors/vim/plugins/aliases.nix
+++ b/pkgs/applications/editors/vim/plugins/aliases.nix
@@ -49,6 +49,7 @@ mapAliases (
     gleam-vim = throw "'vimPlugins.gleam-vim' has been removed: its code was merged into vim."; # Added 2025-06-10
     inlay-hints-nvim = throw "'vimPlugins.inlay-hints-nvim' has been removed, upstream deleted the repository"; # Added 2026-11-19
     leap-ast-nvim = throw "'vimPlugins.leap-ast-nvim' has been removed because it was not updated for the new rewrite of nvim-treesitter"; # Added 2026-12-11
+    markid = throw "'vimPlugins.markid' has been removed because it was not updated for the new rewrite of nvim-treesitter"; # Added 2026-12-11
     mind-nvim = throw "'vimPlugins.mind-nvim' has been removed: the upstream repository got deleted"; # Added 2026-05-03
     minsnip-nvim = throw "'vimPlugins.minsnip-nvim' has been removed: the upstream repository got deleted"; # Added 2025-08-30
     neuron-nvim = throw "'vimPlugins.neuron-nvim' has been removed: archived repository 2023-02-19"; # Added 2025-09-10
diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index fc934847ecf4..094eaee25218 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -9747,20 +9747,6 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
-  markid = buildVimPlugin {
-    pname = "markid";
-    version = "0-unstable-2023-10-18";
-    src = fetchFromGitHub {
-      owner = "David-Kunz";
-      repo = "markid";
-      rev = "9b249e4d2ad0767a1091017cd52264590e41a274";
-      hash = "sha256-xTEKyc3+BadA0q0Kx9MMSdkzApEEYYZMtQqSCbt42Rs=";
-    };
-    meta.homepage = "https://github.com/David-Kunz/markid/";
-    meta.license = getLicenseFromSpdxId "MIT";
-    meta.hydraPlatforms = [ ];
-  };
-
   marks-nvim = buildVimPlugin {
     pname = "marks.nvim";
     version = "0-unstable-2025-05-13";
diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index c6b07f17c637..288ad43f75a2 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -2517,10 +2517,6 @@ assertNoAdditions {
       '';
     };
 
-  markid = super.markid.overrideAttrs {
-    dependencies = [ self.nvim-treesitter-legacy ];
-  };
-
   mason-lspconfig-nvim = super.mason-lspconfig-nvim.overrideAttrs {
     dependencies = with self; [
       mason-nvim
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 52e80b148464..30d0124c5cdd 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -694,7 +694,6 @@ https://github.com/winston0410/mark-radar.nvim/,,
 https://github.com/OXY2DEV/markdoc.nvim/,,
 https://github.com/iamcco/markdown-preview.nvim/,,
 https://github.com/tadmccorkle/markdown.nvim/,,
-https://github.com/David-Kunz/markid/,,
 https://github.com/chentoast/marks.nvim/,,
 https://github.com/OXY2DEV/markview.nvim/,,
 https://github.com/mason-org/mason-lspconfig.nvim/,,
