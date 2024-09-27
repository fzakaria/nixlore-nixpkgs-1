From: "PerchunPak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Revert "vimPlugins.nvim-treesitter: add workaround for #332580"
Date: Fri, 27 Sep 2024 09:27:11 +0000
Message-ID: <344849.patch.8cc8689d8731@nixpkgs.nixlore.dev>
In-Reply-To: <344849@nixpkgs.nixlore.dev>
References: <344849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344849/commits/8cc8689d873177e8b45b4f41150ca1baf6092437
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 98ca865c9dce24c4eba0c163448a9b171453da1c.
---
 .../editors/vim/plugins/nvim-treesitter/overrides.nix  | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
index 066b42da411a..2d36e411f6c9 100644
--- a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
@@ -4,17 +4,9 @@ self: super:
 
 let
   inherit (neovimUtils) grammarToPlugin;
-
-  initialGeneratedGrammars = callPackage ./generated.nix {
+  generatedGrammars = callPackage ./generated.nix {
     inherit (tree-sitter) buildGrammar;
   };
-  grammarOverrides = final: prev: {
-    nix = prev.nix.overrideAttrs {
-      # workaround for https://github.com/NixOS/nixpkgs/issues/332580
-      prePatch = "rm queries/highlights.scm";
-    };
-  };
-  generatedGrammars = lib.fix (lib.extends grammarOverrides (_: initialGeneratedGrammars));
 
   generatedDerivations = lib.filterAttrs (_: lib.isDerivation) generatedGrammars;
 
