From: "PerchunPak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.nvim-treesitter-parsers.ocamllex: fix build on darwin
Date: Tue, 08 Apr 2025 06:41:25 +0000
Message-ID: <397010.patch.99a517284208@nixpkgs.nixlore.dev>
In-Reply-To: <397010@nixpkgs.nixlore.dev>
References: <397010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397010/commits/99a517284208850db675a6ebfb3d2f8cca9157b4
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/314eter/tree-sitter-ocamllex/issues/10
and https://github.com/NixOS/nixpkgs/pull/394636
---
 .../vim/plugins/nvim-treesitter/overrides.nix | 24 +++++++++++++++++--
 1 file changed, 22 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
index 57bf27cfa5d1..643bab355ea9 100644
--- a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   callPackage,
   tree-sitter,
   neovim,
@@ -13,10 +14,29 @@ self: super:
 
 let
   inherit (neovimUtils) grammarToPlugin;
-  generatedGrammars = callPackage ./generated.nix {
-    inherit (tree-sitter) buildGrammar;
+
+  overrides = prev: {
+    ocamllex =
+      if stdenv.hostPlatform.isDarwin then
+        # remove after https://github.com/314eter/tree-sitter-ocamllex/issues/10 is resolved
+        # see https://github.com/NixOS/nixpkgs/pull/394636
+        (prev.ocamllex.overrideAttrs {
+          src = prev.ocamllex.src.override {
+            hash = "sha256-UBGVc98lrtTCp/kYDEFM/8iG9n7Tekx+xbE7Wdyp2uQ=";
+          };
+        })
+      else
+        prev.ocamllex;
   };
 
+  generatedGrammars =
+    let
+      generated = callPackage ./generated.nix {
+        inherit (tree-sitter) buildGrammar;
+      };
+    in
+    lib.overrideExisting generated (overrides generated);
+
   generatedDerivations = lib.filterAttrs (_: lib.isDerivation) generatedGrammars;
 
   # add aliases so grammars from `tree-sitter` are overwritten in `withPlugins`
