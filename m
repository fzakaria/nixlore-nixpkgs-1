From: "Sean Behan" <codebam@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.gen-nvim: init at 2024-12-29
Date: Sat, 04 May 2024 21:49:39 +0000
Message-ID: <309123.patch.979e9693f1fd@nixpkgs.nixlore.dev>
In-Reply-To: <309123@nixpkgs.nixlore.dev>
References: <309123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309123/commits/979e9693f1fd4f664f85f4042ba4a0412fc04937
X-GitHub-Login: codebam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/generated.nix             | 15 ++++++++++++++-
 .../editors/vim/plugins/overrides.nix             |  4 ++++
 .../editors/vim/plugins/vim-plugin-names          |  1 +
 3 files changed, 19 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 4928f5c7b88e..2c911d26b5a1 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -5070,6 +5070,19 @@ final: prev:
     meta.hydraPlatforms = [ ];
   };
 
+  gen-nvim = buildVimPlugin {
+    pname = "gen.nvim";
+    version = "2024-12-29";
+    src = fetchFromGitHub {
+      owner = "David-Kunz";
+      repo = "gen.nvim";
+      rev = "e09a8dbffa139ad60d5b47998fcc8669ead1ebf4";
+      sha256 = "1fl559n01cdckv0mw5d49z72sxxqfqhqhxx1d2025gjix3db4wmk";
+    };
+    meta.homepage = "https://github.com/David-Kunz/gen.nvim/";
+    meta.hydraPlatforms = [ ];
+  };
+
   gen_tags-vim = buildVimPlugin {
     pname = "gen_tags.vim";
     version = "2023-03-06";
@@ -5913,7 +5926,7 @@ final: prev:
       rev = "1b7ec0a713a2aa9965848d8b93f66dc93716fd1c";
       sha256 = "05np3p0lnsra6c6vx3h81vrba3nhwxrqb5l3qkdbx5bl58dds9bn";
     };
-    meta.homepage = "https://github.com/TheBlob42/houdini.nvim";
+    meta.homepage = "https://github.com/TheBlob42/houdini.nvim/";
     meta.hydraPlatforms = [ ];
   };
 
diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 4254136fef87..81907f3a7e34 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -1285,6 +1285,10 @@ in
     '';
   };
 
+  gen-nvim = super.gen-nvim.overrideAttrs {
+    runtimeDeps = [ curl ];
+  };
+
   ghcid = super.ghcid.overrideAttrs {
     configurePhase = "cd plugins/nvim";
   };
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index c8dcabe943a0..7fd33b6350bc 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -388,6 +388,7 @@ https://github.com/gfanto/fzf-lsp.nvim/,,
 https://github.com/junegunn/fzf.vim/,,
 https://github.com/NTBBloodbath/galaxyline.nvim/,,
 https://github.com/gbprod/nord.nvim/,,gbprod-nord
+https://github.com/David-Kunz/gen.nvim/,HEAD,
 https://github.com/jsfaint/gen_tags.vim/,,
 https://github.com/gentoo/gentoo-syntax/,,
 https://github.com/ndmitchell/ghcid/,,
