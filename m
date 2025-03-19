From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vimPlugins.indent-tools-nvim: init at 2023-10-28
Date: Wed, 19 Mar 2025 08:13:54 +0000
Message-ID: <391222.patch.dbda72961905@nixpkgs.nixlore.dev>
In-Reply-To: <391222@nixpkgs.nixlore.dev>
References: <391222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391222/commits/dbda729619056853e785bce17181ba6c6af94ae1
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix | 13 +++++++++++++
 pkgs/applications/editors/vim/plugins/overrides.nix |  8 ++++++++
 .../editors/vim/plugins/vim-plugin-names            |  1 +
 3 files changed, 22 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index f05df01809ff..76b1ecbdd148 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -6138,6 +6138,19 @@ final: prev:
     meta.hydraPlatforms = [ ];
   };
 
+  indent-tools-nvim = buildVimPlugin {
+    pname = "indent-tools.nvim";
+    version = "2023-10-28";
+    src = fetchFromGitHub {
+      owner = "arsham";
+      repo = "indent-tools.nvim";
+      rev = "31b839d65aa04b568fabe5e100a63cc44ef3f5d5";
+      sha256 = "0vw3j9plwi6ari5p5hmds257xw0szlj2ddf75mjfj6nfzd93ni0p";
+    };
+    meta.homepage = "https://github.com/arsham/indent-tools.nvim/";
+    meta.hydraPlatforms = [ ];
+  };
+
   indentLine = buildVimPlugin {
     pname = "indentLine";
     version = "2023-07-14";
diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 5ab9c71590a0..ffa18c0da167 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -1471,6 +1471,14 @@ in
     nvimSkipModule = "ibl.config.types";
   };
 
+  indent-tools-nvim = super.indent-tools-nvim.overrideAttrs {
+    dependencies = with self; [
+      arshlib-nvim
+      nvim-treesitter
+      nvim-treesitter-textobjects
+    ];
+  };
+
   instant-nvim = super.instant-nvim.overrideAttrs {
     nvimSkipModule = [
       # Requires global variable config
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 28424bbbc3d9..cb5f07e43aa3 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -470,6 +470,7 @@ https://github.com/haya14busa/incsearch-easymotion.vim/,,
 https://github.com/haya14busa/incsearch.vim/,,
 https://github.com/lukas-reineke/indent-blankline.nvim/,,
 https://github.com/Darazaki/indent-o-matic/,,
+https://github.com/arsham/indent-tools.nvim/,HEAD,
 https://github.com/Yggdroot/indentLine/,,
 https://github.com/ciaranm/inkpot/,,
 https://github.com/jbyuki/instant.nvim/,HEAD,
