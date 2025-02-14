From: "Pamplemousse" <git@xaviermaso.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.screenkey-nvim: init at 2.4.2
Date: Fri, 14 Feb 2025 10:28:10 +0000
Message-ID: <382003.patch.bd64a15b5b0f@nixpkgs.nixlore.dev>
In-Reply-To: <382003@nixpkgs.nixlore.dev>
References: <382003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382003/commits/bd64a15b5b0fd2673dbdd511a118e7f2fe05bafe
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix | 13 +++++++++++++
 pkgs/applications/editors/vim/plugins/overrides.nix |  5 +++++
 .../editors/vim/plugins/vim-plugin-names            |  1 +
 3 files changed, 19 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index b24928ccc94c..deb2a0d30239 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -12403,6 +12403,19 @@ final: prev:
     meta.hydraPlatforms = [ ];
   };
 
+  screenkey-nvim = buildVimPlugin rec {
+    pname = "screenkey.nvim";
+    version = "2.4.2";
+    src = fetchFromGitHub {
+      owner = "NStefan002";
+      repo = "screenkey.nvim";
+      rev = "v${version}";
+      sha256 = "sha256-EGyIkWcQbCurkBbeHpXvQAKRTovUiNx1xqtXmQba8Gg=";
+    };
+    meta.homepage = "https://github.com/NStefan002/screenkey.nvim";
+    meta.hydraPlatforms = [ ];
+  };
+
   scretch-nvim = buildVimPlugin {
     pname = "scretch.nvim";
     version = "2024-06-12";
diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 27e72add1390..5ea036f8c108 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -39,6 +39,7 @@
   llvmPackages,
   meson,
   neovim-unwrapped,
+  nerd-fonts,
   nim1,
   nodePackages,
   nodejs,
@@ -2824,6 +2825,10 @@ in
     dependencies = [ self.plenary-nvim ];
   };
 
+  screenkey-nvim = super.screenkey-nvim.overrideAttrs {
+    dependencies = [ nerd-fonts.droid-sans-mono ];
+  };
+
   scretch-nvim = super.scretch-nvim.overrideAttrs {
   };
 
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 906fa2a8fb61..6a51b2971e20 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -949,6 +949,7 @@ https://github.com/samodostal/image.nvim/,HEAD,samodostal-image-nvim
 https://github.com/lewis6991/satellite.nvim/,HEAD,
 https://github.com/davidgranstrom/scnvim/,HEAD,
 https://github.com/tiagovla/scope.nvim/,HEAD,
+https://github.com/NStefan002/screenkey.nvim,2.4.x,
 https://github.com/0xJohnnyboy/scretch.nvim/,HEAD,
 https://github.com/Xuyuanp/scrollbar.nvim/,,
 https://github.com/cakebaker/scss-syntax.vim/,,
