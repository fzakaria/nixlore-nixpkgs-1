From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] vimPlugins.nvim-treesitter: remove ocamllex override
Date: Tue, 17 Jun 2025 13:54:25 +0000
Message-ID: <417546.patch.5d87995243d2@nixpkgs.nixlore.dev>
In-Reply-To: <417546@nixpkgs.nixlore.dev>
References: <417546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417546/commits/5d87995243d2cd08a30b877d79ae64e4e62756ac
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was fixed upstream and bumped in
https://github.com/NixOS/nixpkgs/commit/42fa8486dc767cce4bed3b5fb2fdb0f8928ee079

Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
---
 .../vim/plugins/nvim-treesitter/overrides.nix        | 12 ------------
 1 file changed, 12 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
index 643bab355ea9..a71f6faa5e4b 100644
--- a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   callPackage,
   tree-sitter,
   neovim,
@@ -16,17 +15,6 @@ let
   inherit (neovimUtils) grammarToPlugin;
 
   overrides = prev: {
-    ocamllex =
-      if stdenv.hostPlatform.isDarwin then
-        # remove after https://github.com/314eter/tree-sitter-ocamllex/issues/10 is resolved
-        # see https://github.com/NixOS/nixpkgs/pull/394636
-        (prev.ocamllex.overrideAttrs {
-          src = prev.ocamllex.src.override {
-            hash = "sha256-UBGVc98lrtTCp/kYDEFM/8iG9n7Tekx+xbE7Wdyp2uQ=";
-          };
-        })
-      else
-        prev.ocamllex;
   };
 
   generatedGrammars =
