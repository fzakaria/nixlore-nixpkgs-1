From: "Stephen Huan" <stephen.huan@cgdct.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.nvim-treesitter: collate grammars
Date: Wed, 12 Jun 2024 06:16:02 +0000
Message-ID: <319233.patch.54f33c58c45e@nixpkgs.nixlore.dev>
In-Reply-To: <319233@nixpkgs.nixlore.dev>
References: <319233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319233/commits/54f33c58c45e4677699162dbd864adfd363377e1
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vim/plugins/nvim-treesitter/overrides.nix  | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
index 8e3b39e6c177..710528c3561c 100644
--- a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
@@ -36,8 +36,22 @@ let
   # pkgs.vimPlugins.nvim-treesitter.withAllGrammars
   withPlugins =
     f: self.nvim-treesitter.overrideAttrs {
-      passthru.dependencies = map grammarToPlugin
-        (f (tree-sitter.builtGrammars // builtGrammars));
+      passthru.dependencies =
+        let
+          grammars = map grammarToPlugin
+            (f (tree-sitter.builtGrammars // builtGrammars));
+          copyGrammar = grammar:
+            let name = lib.last (lib.splitString "-" grammar.name); in
+            "ln -s ${grammar}/parser/${name}.so $out/parser/${name}.so";
+        in
+        [
+          (runCommand "vimplugin-treesitter-grammars"
+            { meta.platforms = lib.platforms.all; }
+            ''
+              mkdir -p $out/parser
+              ${lib.concatMapStringsSep "\n" copyGrammar grammars}
+            '')
+        ];
     };
 
   withAllGrammars = withPlugins (_: allGrammars);
