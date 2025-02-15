From: "PerchunPak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] vimPlugins.feline-nvim: remove
Date: Sat, 15 Feb 2025 14:48:17 +0000
Message-ID: <382327.patch.05ae7c632313@nixpkgs.nixlore.dev>
In-Reply-To: <382327@nixpkgs.nixlore.dev>
References: <382327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382327/commits/05ae7c632313ccb3008011269112b281f1510068
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream was deprecated for two years and then removed. Consider
using Lualine
---
 pkgs/applications/editors/vim/plugins/aliases.nix   |  1 +
 pkgs/applications/editors/vim/plugins/default.nix   |  1 -
 pkgs/applications/editors/vim/plugins/generated.nix | 13 -------------
 pkgs/applications/editors/vim/plugins/overrides.nix |  4 ----
 .../editors/vim/plugins/vim-plugin-names            |  1 -
 5 files changed, 1 insertion(+), 19 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/aliases.nix b/pkgs/applications/editors/vim/plugins/aliases.nix
index a69af50ef77e..572ba29d2681 100644
--- a/pkgs/applications/editors/vim/plugins/aliases.nix
+++ b/pkgs/applications/editors/vim/plugins/aliases.nix
@@ -70,6 +70,7 @@ mapAliases (
     echodoc = echodoc-vim;
     eighties = vim-eighties;
     extradite = vim-extradite;
+    feline-nvim = throw "feline.nvim has been removed: upstream deleted repository. Consider using lualine"; # Added 2025-02-09
     fugitive = vim-fugitive;
     floating-nvim = throw "floating.nvim has been removed: abandoned by upstream. Use popup-nvim or nui-nvim"; # Added 2024-11-26
     ghc-mod-vim = ghcmod-vim;
diff --git a/pkgs/applications/editors/vim/plugins/default.nix b/pkgs/applications/editors/vim/plugins/default.nix
index 3a4296b34d0c..3063c2e696cf 100644
--- a/pkgs/applications/editors/vim/plugins/default.nix
+++ b/pkgs/applications/editors/vim/plugins/default.nix
@@ -6,7 +6,6 @@
   vimUtils,
   vim,
   llvmPackages,
-  neovim-unwrapped,
   neovimUtils,
 }:
 
diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index da67173bb717..3d965a814849 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -4496,19 +4496,6 @@ final: prev:
     meta.hydraPlatforms = [ ];
   };
 
-  feline-nvim = buildVimPlugin {
-    pname = "feline.nvim";
-    version = "2025-01-24";
-    src = fetchFromGitHub {
-      owner = "freddiehaddad";
-      repo = "feline.nvim";
-      rev = "8184e3765d2a604b73c059f7eeab73212575fb0e";
-      sha256 = "0fwsly72b9s7gjk1sval25mwp3s9v5ha8x1rks50ljcl5xvfzci6";
-    };
-    meta.homepage = "https://github.com/freddiehaddad/feline.nvim/";
-    meta.hydraPlatforms = [ ];
-  };
-
   fennel-vim = buildVimPlugin {
     pname = "fennel.vim";
     version = "2020-11-15";
diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index a52a59353816..21d0388def85 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -1101,10 +1101,6 @@ in
     };
   };
 
-  feline-nvim = super.feline-nvim.overrideAttrs {
-    nvimSkipModule = "minimal_init";
-  };
-
   flash-nvim = super.flash-nvim.overrideAttrs {
     # Docs require lazyvim
     # dependencies = with self; [ lazy-nvim ];
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 906fa2a8fb61..cc086b4dc971 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -343,7 +343,6 @@ https://github.com/Chaitanyabsprip/fastaction.nvim/,HEAD,
 https://github.com/pteroctopus/faster.nvim/,HEAD,
 https://github.com/konfekt/fastfold/,,
 https://github.com/lilydjwg/fcitx.vim/,fcitx5,
-https://github.com/freddiehaddad/feline.nvim/,,
 https://github.com/bakpakin/fennel.vim/,,
 https://github.com/wincent/ferret/,,
 https://github.com/bogado/file-line/,,
