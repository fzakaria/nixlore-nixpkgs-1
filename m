From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins: nativeCheckInputs -> checkInputs
Date: Fri, 10 Jan 2025 00:57:46 +0000
Message-ID: <372523.patch.9f456058b0dc@nixpkgs.nixlore.dev>
In-Reply-To: <372523@nixpkgs.nixlore.dev>
References: <372523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372523/commits/9f456058b0dc001e1a49137eb6f47c87e09a5362
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/overrides.nix         | 24 +++++++++----------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index f2ae2f39bdae..73f16825df5b 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -156,10 +156,10 @@ in
     ];
   };
 
-  astroui = super.astroui.overrideAttrs (oa: {
+  astroui = super.astroui.overrideAttrs {
     # Readme states that astrocore is an optional dependency
-    nativeCheckInputs = oa.nativeCheckInputs ++ [ self.astrocore ];
-  });
+    checkInputs = [ self.astrocore ];
+  };
 
   asyncrun-vim = super.asyncrun-vim.overrideAttrs {
     nvimSkipModule = [
@@ -1055,9 +1055,9 @@ in
     nvimRequireCheck = "fuzzy_nvim";
   };
 
-  fugit2-nvim = super.fugit2-nvim.overrideAttrs (oa: {
+  fugit2-nvim = super.fugit2-nvim.overrideAttrs {
     # Requires web-devicons but mini.icons can mock them up
-    nativeCheckInputs = oa.nativeCheckInputs ++ [
+    checkInputs = [
       self.nvim-web-devicons
     ];
     dependencies = with self; [
@@ -1071,7 +1071,7 @@ in
         'M.library_path = "libgit2"' \
         'M.library_path = "${lib.getLib libgit2}/lib/libgit2${stdenv.hostPlatform.extensions.sharedLibrary}"'
     '';
-  });
+  };
 
   fzf-checkout-vim = super.fzf-checkout-vim.overrideAttrs {
     # The plugin has a makefile which tries to run tests in a docker container.
@@ -1416,10 +1416,10 @@ in
     dependencies = [ self.vim-floaterm ];
   };
 
-  lightline-bufferline = super.lightline-bufferline.overrideAttrs (oa: {
+  lightline-bufferline = super.lightline-bufferline.overrideAttrs {
     # Requires web-devicons but mini.icons can mock them up
-    nativeCheckInputs = oa.nativeCheckInputs ++ [ self.nvim-web-devicons ];
-  });
+    checkInputs = [ self.nvim-web-devicons ];
+  };
 
   lir-nvim = super.lir-nvim.overrideAttrs {
     dependencies = [ self.plenary-nvim ];
@@ -2202,10 +2202,10 @@ in
     ];
   };
 
-  nvim-nonicons = super.nvim-nonicons.overrideAttrs (oa: {
+  nvim-nonicons = super.nvim-nonicons.overrideAttrs {
     # Requires web-devicons but mini.icons can mock them up
-    nativeCheckInputs = oa.nativeCheckInputs ++ [ self.nvim-web-devicons ];
-  });
+    checkInputs = [ self.nvim-web-devicons ];
+  };
 
   nvim-nu = super.nvim-nu.overrideAttrs {
     dependencies = with self; [
