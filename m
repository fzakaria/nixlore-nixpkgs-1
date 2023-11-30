From: "lychee" <itslychee@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] vimPlugins.coc-ruff: init at 0.5.4
Date: Thu, 30 Nov 2023 22:18:54 +0000
Message-ID: <271297.patch.a6f223d3131e@nixpkgs.nixlore.dev>
In-Reply-To: <271297@nixpkgs.nixlore.dev>
References: <271297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271297/commits/a6f223d3131e0b55c861156083b46f64a0924dc1
X-GitHub-Login: itslychee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/overrides.nix    | 5 +++++
 pkgs/applications/editors/vim/plugins/vim-plugin-names | 1 -
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index ce74644b951e..f96b9a109e04 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -323,6 +323,11 @@ self: super: {
     inherit (nodePackages."@yaegassy/coc-nginx") version meta;
     src = "${nodePackages."@yaegassy/coc-nginx"}/lib/node_modules/@yaegassy/coc-nginx";
   };
+  coc-ruff = buildVimPlugin {
+    pname = "coc-ruff";
+    inherit (nodePackages."@yaegassy/coc-ruff") version meta;
+    src = "${nodePackages."@yaegassy/coc-ruff"}/lib/node_modules/@yaegassy/coc-ruff";
+  };
 
   command-t = super.command-t.overrideAttrs {
     nativeBuildInputs = [ getconf ruby ];
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index f4c25e635918..4f7d3b239633 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -166,7 +166,6 @@ https://github.com/neoclide/coc-denite/,,
 https://github.com/antoinemadec/coc-fzf/,,
 https://github.com/josa42/coc-lua/,,
 https://github.com/neoclide/coc-neco/,,
-https://github.com/yaegassy/coc-ruff/,HEAD,
 https://github.com/coc-extensions/coc-svelte/,,
 https://github.com/iamcco/coc-tailwindcss/,,
 https://github.com/neoclide/coc.nvim/,release,
