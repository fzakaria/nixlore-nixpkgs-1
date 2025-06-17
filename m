From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] vimPlugins.nvim-treesitter: check-queries use writableTmpDirAsHomeHook
Date: Tue, 17 Jun 2025 13:54:28 +0000
Message-ID: <417546.patch.510ac1d05176@nixpkgs.nixlore.dev>
In-Reply-To: <417546@nixpkgs.nixlore.dev>
References: <417546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417546/commits/510ac1d051764cdc4d42789961c953976a8ea0e2
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
---
 .../editors/vim/plugins/nvim-treesitter/overrides.nix      | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
index 4f929a099113..e7ff898d8257 100644
--- a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
@@ -7,6 +7,7 @@
   runCommand,
   vimPlugins,
   tree-sitter-grammars,
+  writableTmpDirAsHomeHook,
 }:
 
 self: super:
@@ -88,12 +89,14 @@ in
         in
         runCommand "nvim-treesitter-check-queries"
           {
-            nativeBuildInputs = [ nvimWithAllGrammars ];
+            nativeBuildInputs = [
+              nvimWithAllGrammars
+              writableTmpDirAsHomeHook
+            ];
             CI = true;
           }
           ''
             touch $out
-            export HOME=$(mktemp -d)
             ln -s ${withAllGrammars}/CONTRIBUTING.md .
             export ALLOWED_INSTALLATION_FAILURES=ipkg,norg
 
