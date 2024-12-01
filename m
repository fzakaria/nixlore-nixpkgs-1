From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] vimPlugins: add require checks
Date: Sun, 01 Dec 2024 16:41:20 +0000
Message-ID: <360800.patch.a3ddcf0fcdaa@nixpkgs.nixlore.dev>
In-Reply-To: <360800@nixpkgs.nixlore.dev>
References: <360800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360800/commits/a3ddcf0fcdaa0f9c2feb71159b7287deb400b0e4
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some plugins have modules that require setup called or a config/opts.
Just requiring the main module instead of creating a large list of
skips.
---
 .../editors/vim/plugins/overrides.nix         | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 8e4cd85b12e2..b9c241e18114 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -158,6 +158,10 @@ in
     nvimRequireCheck = "advanced_git_search.utils";
   };
 
+  astrotheme = super.astrotheme.overrideAttrs {
+    nvimRequireCheck = "astrotheme";
+  };
+
   animation-nvim = super.animation-nvim.overrideAttrs {
     dependencies = [ self.middleclass ];
     nvimRequireCheck = "animation";
@@ -266,6 +270,12 @@ in
     dependencies = [ self.lush-nvim ];
   };
 
+  ccc-nvim = super.ccc-nvim.overrideAttrs {
+    # ccc auto-discover requires all pass
+    # but there's a bootstrap module that hangs forever if we dont stop on first success
+    nvimRequireCheck = "ccc";
+  };
+
   chadtree = super.chadtree.overrideAttrs {
     buildInputs = [
       python3
@@ -1340,6 +1350,16 @@ in
     nvimRequireCheck = "lspecho";
   };
 
+  lspsaga-nvim = super.lspsaga-nvim.overrideAttrs {
+    # Other modules require setup call first
+    nvimRequireCheck = "lspsaga";
+  };
+
+  ltex_extra-nvim = super.ltex_extra-nvim.overrideAttrs {
+    # Other modules require setup call first
+    nvimRequireCheck = "ltex_extra";
+  };
+
   lualine-lsp-progress = super.lualine-lsp-progress.overrideAttrs {
     dependencies = [ self.lualine-nvim ];
   };
@@ -1472,6 +1492,8 @@ in
 
   mkdnflow-nvim = super.mkdnflow-nvim.overrideAttrs {
     dependencies = [ self.plenary-nvim ];
+    # Requires setup call and has optional nvim-cmp dependency
+    nvimRequireCheck = "mkdnflow";
   };
 
   moveline-nvim =
