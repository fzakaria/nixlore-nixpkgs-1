From: "David Cox" <david@integrated-reasoning.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.codecompanion.nvim: init at 2024-10-09
Date: Sun, 11 Aug 2024 23:25:43 +0000
Message-ID: <334011.patch.e2b00fcccce4@nixpkgs.nixlore.dev>
In-Reply-To: <334011@nixpkgs.nixlore.dev>
References: <334011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334011/commits/e2b00fcccce4c63bf7dd03fc6a597d2ffd7078b7
X-GitHub-Login: david-r-cox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix  | 12 ++++++++++++
 pkgs/applications/editors/vim/plugins/overrides.nix  | 12 ++++++++++++
 .../editors/vim/plugins/vim-plugin-names             |  1 +
 3 files changed, 25 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 86aa4ca17269..dec7f908e79c 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -9570,6 +9570,18 @@ final: prev:
     meta.homepage = "https://github.com/nomnivore/ollama.nvim/";
   };
 
+  codecompanion-nvim = buildVimPlugin {
+    pname = "codecompanion.nvim";
+    version = "2024-10-09";
+    src = fetchFromGitHub {
+      owner = "olimorris";
+      repo = "codecompanion.nvim";
+      rev = "dba83b9c632d099a6f8acc3cc178f7b51156750f";
+      sha256 = "1m4qcyx9nx4h4vqn1wgardql5gm5gvnwrpaplfa46380fsz716si";
+    };
+    meta.homepage = "https://github.com/olimorris/codecompanion.nvim/";
+  };
+
   omni-vim = buildVimPlugin {
     pname = "omni.vim";
     version = "2022-06-17";
diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index bb74c4a41733..204c47c59739 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -478,6 +478,18 @@ in
     src = "${nodePackages."@yaegassy/coc-nginx"}/lib/node_modules/@yaegassy/coc-nginx";
   };
 
+  codecompanion-nvim = super.codecompanion-nvim.overrideAttrs {
+    buildInputs = [ curl ];
+    dependencies = with self; [
+      plenary-nvim
+      nvim-treesitter
+    ];
+    postFixup = ''
+      mkdir -p $target/binaries/${curl.version}
+      ln -s ${curl}/bin/ $target/binaries/${curl.version}/curl
+    '';
+  };
+
   codeium-nvim =
     let
       # Update according to https://github.com/Exafunction/codeium.nvim/blob/main/lua/codeium/versions.json
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 4bb2712e70e3..621529b3f12a 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -194,6 +194,7 @@ https://github.com/coc-extensions/coc-svelte/,,
 https://github.com/iamcco/coc-tailwindcss/,,
 https://github.com/neoclide/coc.nvim/,release,
 https://github.com/manicmaniac/coconut.vim/,HEAD,
+https://github.com/olimorris/codecompanion.nvim/,HEAD,
 https://github.com/Exafunction/codeium.nvim/,HEAD,
 https://github.com/Exafunction/codeium.vim/,HEAD,
 https://github.com/mistricky/codesnap.nvim/,HEAD,
