From: "PerchunPak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.nvim-treesitter: workaround for duplicate grammars
Date: Wed, 04 Sep 2024 17:12:39 +0000
Message-ID: <339589.patch.ad67b0f76ad8@nixpkgs.nixlore.dev>
In-Reply-To: <339589@nixpkgs.nixlore.dev>
References: <339589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339589/commits/ad67b0f76ad86baf2d3e28e8a0942ffdd03f00fd
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/pull/339076#issuecomment-2329585080
---
 .../editors/vim/plugins/nvim-treesitter/overrides.nix           | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
index 710528c3561c..c7cd3266d9c7 100644
--- a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
@@ -42,7 +42,7 @@ let
             (f (tree-sitter.builtGrammars // builtGrammars));
           copyGrammar = grammar:
             let name = lib.last (lib.splitString "-" grammar.name); in
-            "ln -s ${grammar}/parser/${name}.so $out/parser/${name}.so";
+            "ln -sf ${grammar}/parser/${name}.so $out/parser/${name}.so";
         in
         [
           (runCommand "vimplugin-treesitter-grammars"
