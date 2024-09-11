From: "Christoph Herb" <52382992+chrishrb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vimPlugins.gx-nvim: init at 2024-08-06
Date: Wed, 11 Sep 2024 20:00:48 +0000
Message-ID: <341240.patch.0d049b161f86@nixpkgs.nixlore.dev>
In-Reply-To: <341240@nixpkgs.nixlore.dev>
References: <341240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341240/commits/0d049b161f86a9bc0bc1440c64b5c620acb339b0
X-GitHub-Login: chrishrb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix | 13 +++++++++++++
 pkgs/applications/editors/vim/plugins/overrides.nix |  5 +++++
 .../editors/vim/plugins/vim-plugin-names            |  1 +
 3 files changed, 19 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 8cb9f69f46d4..eb4fec6f66dc 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -4667,6 +4667,19 @@ final: prev:
     meta.homepage = "https://github.com/junegunn/gv.vim/";
   };
 
+  gx-nvim = buildVimPlugin {
+    pname = "gx.nvim";
+    version = "2024-09-11";
+    src = fetchFromGitHub {
+      owner = "chrishrb";
+      repo = "gx.nvim";
+      rev = "cc70d112b14d18dd7b123a5d5288266a60e8189e";
+      sha256 = "0r6ga1nixwjdgqh413pa6nvvn79bq80dg8xgijyg6l6i8k6r5f8v";
+      fetchSubmodules = true;
+    };
+    meta.homepage = "https://github.com/chrishrb/gx.nvim/";
+  };
+
   hardhat-nvim = buildVimPlugin {
     pname = "hardhat.nvim";
     version = "2024-09-03";
diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index a544d4ad2131..c445b2780019 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -65,6 +65,7 @@
 , zathura
 , zenity
 , zsh
+, xdg-utils
 , # codeium-nvim dependencies
   codeium
 , # codesnap-nvim dependencies
@@ -892,6 +893,10 @@
     dependencies = with self; [ guard-collection ];
   };
 
+  gx-nvim = super.gx-nvim.overrideAttrs {
+    dependencies = lib.optional stdenv.hostPlatform.isLinux xdg-utils;
+  };
+
   hardhat-nvim = super.hardhat-nvim.overrideAttrs {
     dependencies = with self; [ overseer-nvim plenary-nvim ];
 
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index cba86f4fee7c..55a578429df5 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -389,6 +389,7 @@ https://github.com/nvimdev/guard.nvim/,HEAD,
 https://github.com/nmac427/guess-indent.nvim/,HEAD,
 https://github.com/sjl/gundo.vim/,,
 https://github.com/junegunn/gv.vim/,,
+https://github.com/chrishrb/gx.nvim/,HEAD,
 https://github.com/TheSnakeWitcher/hardhat.nvim/,HEAD,
 https://github.com/m4xshen/hardtime.nvim/,HEAD,
 https://git.sr.ht/~sircmpwn/hare.vim,HEAD,
