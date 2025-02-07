From: "Pamplemousse" <git@xaviermaso.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.telescope-emoji-nvim: init at 2022-12-08
Date: Fri, 07 Feb 2025 16:53:33 +0000
Message-ID: <380139.patch.e93942948aa4@nixpkgs.nixlore.dev>
In-Reply-To: <380139@nixpkgs.nixlore.dev>
References: <380139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380139/commits/e93942948aa4091bbce5d658d065915f17b0977b
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix  | 12 ++++++++++++
 pkgs/applications/editors/vim/plugins/overrides.nix  |  4 ++++
 .../editors/vim/plugins/vim-plugin-names             |  1 +
 3 files changed, 17 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index b9536010ad43..3e23b2645e78 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -13652,6 +13652,18 @@ final: prev:
     meta.hydraPlatforms = [ ];
   };
 
+  telescope-emoji-nvim = buildVimPlugin {
+    pname = "telescope-emoji.nvim";
+    version = "2022-12-08";
+    src = fetchFromGitHub {
+      owner = "xiyaowong";
+      repo = "telescope-emoji.nvim";
+      rev = "86248d97be84a1ce83f0541500ef9edc99ea2aa1";
+      sha256 = "18m46gj68xv6basaqzbschr60sc9xzi4dx21cvnx401bk97cqpgi";
+    };
+    meta.homepage = "https://github.com/xiyaowong/telescope-emoji.nvim/";
+  };
+
   telescope-file-browser-nvim = buildVimPlugin {
     pname = "telescope-file-browser.nvim";
     version = "2024-10-24";
diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 192fb659fdb7..09e22991ea75 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -3149,6 +3149,10 @@ in
     ];
   };
 
+  telescope-emoji-nvim = super.telescope-emoji-nvim.overrideAttrs {
+    dependencies = [ self.telescope-nvim ];
+  };
+
   telescope-frecency-nvim = super.telescope-frecency-nvim.overrideAttrs {
     dependencies = with self; [
       sqlite-lua
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 5754bac3d653..d3cb6dcc6098 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -1044,6 +1044,7 @@ https://github.com/GustavoKatel/telescope-asynctasks.nvim/,,
 https://github.com/nvim-telescope/telescope-cheat.nvim/,,
 https://github.com/fannheyward/telescope-coc.nvim/,,
 https://github.com/nvim-telescope/telescope-dap.nvim/,,
+https://github.com/xiyaowong/telescope-emoji.nvim/,HEAD,
 https://github.com/nvim-telescope/telescope-file-browser.nvim/,,
 https://github.com/nvim-telescope/telescope-frecency.nvim/,,
 https://github.com/nvim-telescope/telescope-fzf-native.nvim/,,
