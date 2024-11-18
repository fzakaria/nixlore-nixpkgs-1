From: "birdee" <birdee@birdee.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neovimUtils.grammarToPlugin: improve error message on invalid grammarPlugins
Date: Mon, 18 Nov 2024 19:32:50 +0000
Message-ID: <357062.patch.600f8504be7f@nixpkgs.nixlore.dev>
In-Reply-To: <357062@nixpkgs.nixlore.dev>
References: <357062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357062/commits/600f8504be7fdba57ec605ef64c7d9a2b33e5ea5
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update pkgs/applications/editors/neovim/utils.nix

Co-authored-by: Perchun Pak <github@perchun.it>

Update pkgs/applications/editors/neovim/utils.nix

Co-authored-by: Austin Horstman <khaneliman12@gmail.com>

Update pkgs/applications/editors/neovim/utils.nix

OH

Co-authored-by: Austin Horstman <khaneliman12@gmail.com>
---
 pkgs/applications/editors/neovim/utils.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/neovim/utils.nix b/pkgs/applications/editors/neovim/utils.nix
index 158bc31e8bb3..74a313c4196d 100644
--- a/pkgs/applications/editors/neovim/utils.nix
+++ b/pkgs/applications/editors/neovim/utils.nix
@@ -176,7 +176,11 @@ let
         (lib.replaceStrings [ "-" ] [ "_" ])
       ];
 
-      nvimGrammars = lib.mapAttrsToList (name: value: value.origGrammar) vimPlugins.nvim-treesitter.grammarPlugins;
+      nvimGrammars = lib.mapAttrsToList (
+        name: value:
+        value.origGrammar
+          or (builtins.throw "additions to `pkgs.vimPlugins.nvim-treesitter.grammarPlugins` set should be passed through `pkgs.neovimUtils.grammarToPlugin` first")
+      ) vimPlugins.nvim-treesitter.grammarPlugins;
       isNvimGrammar = x: builtins.elem x nvimGrammars;
 
       toNvimTreesitterGrammar = callPackage ({ }:
