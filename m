From: "jfvillablanca" <jfvillablanca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vimPlugins: resolve github repository redirects
Date: Wed, 15 Nov 2023 11:46:36 +0000
Message-ID: <267655.patch.6230432a7dad@nixpkgs.nixlore.dev>
In-Reply-To: <267655@nixpkgs.nixlore.dev>
References: <267655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267655/commits/6230432a7dadb646c7119dc4bb86488a983f4349
X-GitHub-Login: jfvillablanca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/generated.nix         | 24 +++++++++----------
 .../editors/vim/plugins/vim-plugin-names      |  1 +
 2 files changed, 13 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 11ffed8a988e..4b2ea82b298a 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -6455,6 +6455,18 @@ final: prev:
     meta.homepage = "https://github.com/Xuyuanp/nerdtree-git-plugin/";
   };
 
+  nerdy-nvim = buildVimPlugin {
+    pname = "nerdy.nvim";
+    version = "2023-10-09";
+    src = fetchFromGitHub {
+      owner = "2KAbhishek";
+      repo = "nerdy.nvim";
+      rev = "061b0c8b5d56dcc9d3aba90be94593070f299878";
+      sha256 = "06ihrqkcp4ayms656rkv8c9wabvdzxy2a3kmdsdcyq3lb0ryx8sm";
+    };
+    meta.homepage = "https://github.com/2KAbhishek/nerdy.nvim/";
+  };
+
   netman-nvim = buildVimPlugin {
     pname = "netman.nvim";
     version = "2023-04-19";
@@ -16022,18 +16034,6 @@ final: prev:
     meta.homepage = "https://github.com/nanotee/zoxide.vim/";
   };
 
-  nerdy-nvim = buildVimPlugin {
-    pname = "nerdy.nvim";
-    version = "2023-10-09";
-    src = fetchFromGitHub {
-      owner = "2KAbhishek";
-      repo = "nerdy.nvim";
-      rev = "061b0c8b5d56dcc9d3aba90be94593070f299878";
-      sha256 = "06ihrqkcp4ayms656rkv8c9wabvdzxy2a3kmdsdcyq3lb0ryx8sm";
-    };
-    meta.homepage = "https://github.com/2KAbhishek/nerdy.nvim/";
-  };
-
   catppuccin-nvim = buildVimPlugin {
     pname = "catppuccin-nvim";
     version = "2023-11-14";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index ff93512e5c17..327e86da3cc5 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -541,6 +541,7 @@ https://github.com/Shougo/neoyank.vim/,,
 https://github.com/preservim/nerdcommenter/,,
 https://github.com/preservim/nerdtree/,,
 https://github.com/Xuyuanp/nerdtree-git-plugin/,,
+https://github.com/2KAbhishek/nerdy.nvim/,,
 https://github.com/miversen33/netman.nvim/,HEAD,
 https://github.com/oberblastmeister/neuron.nvim/,,
 https://github.com/fiatjaf/neuron.vim/,,
