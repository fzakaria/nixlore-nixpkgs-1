From: =?utf-8?q?Daniel_N=C3=A4gele?= <git@danieln.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.quicker-nvim: init at 2024-11-14
Date: Sun, 22 Dec 2024 18:33:49 +0000
Message-ID: <367424.patch.4b2af9befee0@nixpkgs.nixlore.dev>
In-Reply-To: <367424@nixpkgs.nixlore.dev>
References: <367424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367424/commits/4b2af9befee0e6c7ab1215769305eab4e9218f85
X-GitHub-Login: debugloop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix  | 12 ++++++++++++
 pkgs/applications/editors/vim/plugins/overrides.nix  |  4 ++++
 .../editors/vim/plugins/vim-plugin-names             |  1 +
 3 files changed, 17 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index c7c6fb0ab8e3..3b094ab446f0 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -10677,6 +10677,18 @@ final: prev:
     meta.homepage = "https://github.com/unblevable/quick-scope/";
   };
 
+  quicker-nvim = buildVimPlugin {
+    pname = "quicker.nvim";
+    version = "2024-11-14";
+    src = fetchFromGitHub {
+      owner = "stevearc";
+      repo = "quicker.nvim";
+      rev = "049d66534d3de5920663ee1b8dd0096d70f55a67";
+      sha256 = "052bsqgjk3gh80vqpisv972d3snlf4hgmxag3hkhca5mp7zcpp2x";
+    };
+    meta.homepage = "https://github.com/stevearc/quicker.nvim/";
+  };
+
   quickfix-reflector-vim = buildVimPlugin {
     pname = "quickfix-reflector.vim";
     version = "2022-02-02";
diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index c33700632a13..93224be64bf0 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -2453,6 +2453,10 @@ in
     ];
   };
 
+  quicker-nvim = super.quicker-nvim.overrideAttrs {
+    nvimRequireCheck = "quicker";
+  };
+
   rainbow-delimiters-nvim = super.rainbow-delimiters-nvim.overrideAttrs {
     nvimSkipModule = [
       # rainbow-delimiters.types.lua
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 418ae160aa24..3ae5acddbde0 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -886,6 +886,7 @@ https://github.com/AlphaTechnolog/pywal.nvim/,,
 https://github.com/codethread/qmk.nvim/,HEAD,
 https://github.com/quarto-dev/quarto-nvim/,,
 https://github.com/unblevable/quick-scope/,,
+https://github.com/stevearc/quicker.nvim/,HEAD,
 https://github.com/stefandtw/quickfix-reflector.vim/,,
 https://github.com/dannyob/quickfixstatus/,,
 https://github.com/jbyuki/quickmath.nvim/,HEAD,
