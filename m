From: "Pietro Albini" <pietro@pietroalbini.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.bufresize-nvim: init at 2022-03-21
Date: Tue, 04 Feb 2025 21:57:46 +0000
Message-ID: <379423.patch.047d4b1cf38b@nixpkgs.nixlore.dev>
In-Reply-To: <379423@nixpkgs.nixlore.dev>
References: <379423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379423/commits/047d4b1cf38b82907d664f7a68c257c7ce854868
X-GitHub-Login: emilyalbini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix  | 12 ++++++++++++
 pkgs/applications/editors/vim/plugins/overrides.nix  |  4 ++++
 .../editors/vim/plugins/vim-plugin-names             |  1 +
 3 files changed, 17 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 7a5302ba4418..722788049d8a 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -1530,6 +1530,18 @@ final: prev:
     meta.homepage = "https://github.com/kwkarlwang/bufjump.nvim/";
   };
 
+  bufresize-nvim = buildVimPlugin {
+    pname = "bufresize.nvim";
+    version = "2022-03-21";
+    src = fetchFromGitHub {
+      owner = "kwkarlwang";
+      repo = "bufresize.nvim";
+      rev = "3b19527ab936d6910484dcc20fb59bdb12322d8b";
+      sha256 = "1s0zmpwg7z76l3ca1p426mkh33cw94m18q7rfsvnz4h4xwlsafpa";
+    };
+    meta.homepage = "https://github.com/kwkarlwang/bufresize.nvim/";
+  };
+
   bullets-vim = buildVimPlugin {
     pname = "bullets.vim";
     version = "2024-08-04";
diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 3eee2de2dd1c..192fb659fdb7 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -313,6 +313,10 @@ in
     nvimSkipModule = [ "bufferline.commands" ];
   };
 
+  bufresize-nvim = super.bufresize-nvim.overrideAttrs {
+    meta.license = lib.licenses.mit;
+  };
+
   catppuccin-nvim = super.catppuccin-nvim.overrideAttrs {
     nvimSkipModule = [
       "catppuccin.groups.integrations.noice"
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 1a3640d1a7e6..5754bac3d653 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -125,6 +125,7 @@ https://github.com/jlanzarotta/bufexplorer/,,
 https://github.com/AndrewRadev/bufferize.vim/,HEAD,
 https://github.com/akinsho/bufferline.nvim/,,
 https://github.com/kwkarlwang/bufjump.nvim/,HEAD,
+https://github.com/kwkarlwang/bufresize.nvim/,HEAD,
 https://github.com/bullets-vim/bullets.vim/,,
 https://github.com/itchyny/calendar.vim/,,
 https://github.com/bkad/camelcasemotion/,,
