From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vimPlugins.lsp-progress-nvim: init at 1.0.13-1
Date: Tue, 27 Aug 2024 13:52:04 +0000
Message-ID: <337717.patch.341610082b11@nixpkgs.nixlore.dev>
In-Reply-To: <337717@nixpkgs.nixlore.dev>
References: <337717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337717/commits/341610082b118a83b6eaf524e178fa0f879d3005
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/luarocks-packages.csv           | 2 +-
 pkgs/applications/editors/vim/plugins/overrides.nix | 5 +++++
 pkgs/development/lua-modules/generated-packages.nix | 2 +-
 3 files changed, 7 insertions(+), 2 deletions(-)

diff --git a/maintainers/scripts/luarocks-packages.csv b/maintainers/scripts/luarocks-packages.csv
index d670a4bba7fe..26b5dc52be6f 100644
--- a/maintainers/scripts/luarocks-packages.csv
+++ b/maintainers/scripts/luarocks-packages.csv
@@ -45,7 +45,7 @@ lpeglabel,,,,1.6.0,,
 lrexlib-gnu,,,,,,
 lrexlib-pcre,,,,,,vyp
 lrexlib-posix,,,,,,
-lsp-progress.nvim,,,,,,linrongbin16
+lsp-progress.nvim,,,,,,gepbird
 lua-cjson,,,,,,
 lua-cmsgpack,,,,,,
 lua-curl,,,,,,
diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index fe85fcf4b567..976c5e9d93ef 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -1004,6 +1004,11 @@
     dependencies = with self; [ plenary-nvim ];
   };
 
+  lsp-progress-nvim = neovimUtils.buildNeovimPlugin {
+    luaAttr = "lsp-progress-nvim";
+    nvimRequireCheck = "lsp-progress";
+  };
+
   luasnip = super.luasnip.overrideAttrs {
     dependencies = with self; [ luaPackages.jsregexp ];
   };
diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
index 4971f7779015..aec5d2b0b896 100644
--- a/pkgs/development/lua-modules/generated-packages.nix
+++ b/pkgs/development/lua-modules/generated-packages.nix
@@ -1104,7 +1104,7 @@ buildLuarocksPackage {
   meta = {
     homepage = "https://linrongbin16.github.io/lsp-progress.nvim/";
     description = "A performant lsp progress status for Neovim.";
-    maintainers = with lib.maintainers; [ linrongbin16 ];
+    maintainers = with lib.maintainers; [ gepbird ];
     license.fullName = "MIT";
   };
 }) {};
