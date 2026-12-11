From: "Perchun Pak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] vimPlugins.nvim-treesitter-sexp: drop
Date: Fri, 11 Dec 2026 17:36:37 +0000
Message-ID: <600928.patch.e93c5eb14f9c@nixpkgs.nixlore.dev>
In-Reply-To: <600928@nixpkgs.nixlore.dev>
References: <600928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600928/commits/e93c5eb14f9c3848b549174a92726c945948a4eb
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
index 2e3ea274b112..2188bfc59fbd 100644
--- a/pkgs/applications/editors/vim/plugins/aliases.nix
+++ b/pkgs/applications/editors/vim/plugins/aliases.nix
@@ -60,6 +60,7 @@ mapAliases (
     nvim-treesitter-pairs = throw "'vimPlugins.nvim-treesitter-pairs' has been removed because it was not updated for the new rewrite of nvim-treesitter"; # Added 2026-12-11
     nvim-treesitter-pyfold = throw "'vimPlugins.nvim-treesitter-pyfold' has been removed because it was not updated for the new rewrite of nvim-treesitter"; # Added 2026-12-11
     nvim-treesitter-refactor = throw "'vimPlugins.nvim-treesitter-refactor' has been removed because it was not updated for the new rewrite of nvim-treesitter"; # Added 2026-12-11
+    nvim-treesitter-sexp = throw "'vimPlugins.nvim-treesitter-sexp' has been removed because it was not updated for the new rewrite of nvim-treesitter"; # Added 2026-12-11
     nvim-ts-rainbow = throw "'vimPlugins.nvim-ts-rainbow' has been deprecated: Use rainbow-delimiters-nvim"; # Added 2023-11-30
     nvim-ts-rainbow2 = throw "'vimPlugins.nvim-ts-rainbow2' has been deprecated: Use rainbow-delimiters-nvim"; # Added 2023-11-30
     peskcolor-vim = throw "'vimPlugins.peskcolor-vim' has been removed: abandoned by upstream"; # Added 2024-08-23
diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index c60ac0ff7dbb..e077cd27e480 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -14083,20 +14083,6 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
-  nvim-treesitter-sexp = buildVimPlugin {
-    pname = "nvim-treesitter-sexp";
-    version = "0-unstable-2024-06-07";
-    src = fetchFromGitHub {
-      owner = "PaterJason";
-      repo = "nvim-treesitter-sexp";
-      rev = "32509f4071f9c8ba5655bf2e1ccf1f1cd8447da0";
-      hash = "sha256-ehpGvHnY28Ym55B7ituwcvZmGmLt1x92J5M+m8j1ytU=";
-    };
-    meta.homepage = "https://github.com/PaterJason/nvim-treesitter-sexp/";
-    meta.license = getLicenseFromSpdxId "MIT";
-    meta.hydraPlatforms = [ ];
-  };
-
   nvim-treesitter-textobjects = buildVimPlugin {
     pname = "nvim-treesitter-textobjects";
     version = "0-unstable-2026-09-03";
diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 142e55e35bf0..187352012df8 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -3614,10 +3614,6 @@ assertNoAdditions {
     else
       drv;
 
-  nvim-treesitter-sexp = super.nvim-treesitter-sexp.overrideAttrs {
-    dependencies = [ self.nvim-treesitter-legacy ];
-  };
-
   nvim-treesitter-textobjects = super.nvim-treesitter-textobjects.overrideAttrs {
     dependencies = [ self.nvim-treesitter ];
   };
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index a1e486ab0f5e..d96811d8da46 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -1004,7 +1004,6 @@ https://github.com/nvim-treesitter/nvim-treesitter/,,
 https://github.com/nvim-treesitter/nvim-treesitter-context/,,
 https://github.com/RRethy/nvim-treesitter-endwise/,,
 https://github.com/nvim-treesitter/nvim-treesitter-locals/,,
-https://github.com/PaterJason/nvim-treesitter-sexp/,,
 https://github.com/nvim-treesitter/nvim-treesitter-textobjects/,main,
 https://github.com/nvim-treesitter/nvim-treesitter-textobjects/,master,nvim-treesitter-textobjects-legacy
 https://github.com/RRethy/nvim-treesitter-textsubjects/,,
