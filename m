From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins: remove unnecessary dependency
Date: Fri, 20 Dec 2024 05:28:38 +0000
Message-ID: <366722.patch.3642cf2b1cbb@nixpkgs.nixlore.dev>
In-Reply-To: <366722@nixpkgs.nixlore.dev>
References: <366722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366722/commits/3642cf2b1cbb3377023f26c940222758e3b9f67f
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't need to include darwin frameworks explicitly anymore.
---
 pkgs/applications/editors/vim/plugins/default.nix   | 2 --
 pkgs/applications/editors/vim/plugins/overrides.nix | 8 --------
 2 files changed, 10 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/default.nix b/pkgs/applications/editors/vim/plugins/default.nix
index 4ee82593a198..3a4296b34d0c 100644
--- a/pkgs/applications/editors/vim/plugins/default.nix
+++ b/pkgs/applications/editors/vim/plugins/default.nix
@@ -5,7 +5,6 @@
   lib,
   vimUtils,
   vim,
-  darwin,
   llvmPackages,
   neovim-unwrapped,
   neovimUtils,
@@ -33,7 +32,6 @@ let
   # If additional modifications to the build process are required,
   # add to ./overrides.nix.
   overrides = callPackage ./overrides.nix {
-    inherit (darwin.apple_sdk.frameworks) Cocoa CoreFoundation CoreServices;
     inherit buildVimPlugin;
     inherit llvmPackages;
   };
diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 4ef06ebcf43c..d1fc482c02ff 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -17,7 +17,6 @@
   rustPlatform,
   # Misc dependencies
   arrow-cpp,
-  Cocoa,
   coc-clangd,
   coc-css,
   coc-diagnostic,
@@ -79,9 +78,6 @@
   cmake,
   icu,
   ncurses,
-  # LanguageClient-neovim dependencies
-  CoreFoundation,
-  CoreServices,
   # nvim-treesitter dependencies
   callPackage,
   # Preview-nvim dependencies
@@ -3137,10 +3133,6 @@ in
     dependencies = [ self.tlib_vim ];
   };
 
-  vim-addon-manager = super.vim-addon-manager.overrideAttrs {
-    buildInputs = lib.optional stdenv.hostPlatform.isDarwin Cocoa;
-  };
-
   vim-addon-mru = super.vim-addon-mru.overrideAttrs {
     dependencies = with self; [
       vim-addon-other
