From: "Gerg-L" <GregLeyda@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nvim-treesitter: use buildEnv to reduce rtp pollution
Date: Sun, 18 May 2025 15:41:39 +0000
Message-ID: <408432.patch.ecec3777da7d@nixpkgs.nixlore.dev>
In-Reply-To: <408432@nixpkgs.nixlore.dev>
References: <408432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408432/commits/ecec3777da7df1ad82a486219895c1aeafc1bc10
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vim/plugins/nvim-treesitter/overrides.nix       | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
index 643bab355ea9..cd69adeba5fa 100644
--- a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
@@ -8,6 +8,7 @@
   runCommand,
   vimPlugins,
   tree-sitter-grammars,
+  buildEnv,
 }:
 
 self: super:
@@ -68,8 +69,16 @@ let
   # pkgs.vimPlugins.nvim-treesitter.withAllGrammars
   withPlugins =
     f:
-    self.nvim-treesitter.overrideAttrs {
-      passthru.dependencies = map grammarToPlugin (f (tree-sitter.builtGrammars // builtGrammars));
+    buildEnv {
+      inherit (super.nvim-treesitter)
+        name
+        pname
+        version
+        passthru
+        ;
+      paths = [
+        self.nvim-treesitter
+      ] ++ map grammarToPlugin (f (tree-sitter.builtGrammars // builtGrammars));
     };
 
   withAllGrammars = withPlugins (_: allGrammars);
