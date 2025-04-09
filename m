From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPluginsUpdater: fix format of generated output
Date: Wed, 09 Apr 2025 20:44:18 +0000
Message-ID: <397482.patch.96c81c3f8fe3@nixpkgs.nixlore.dev>
In-Reply-To: <397482@nixpkgs.nixlore.dev>
References: <397482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397482/commits/96c81c3f8fe38f77e678122f1ca83ef273645923
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/editors/vim/plugins/utils/update.py | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/utils/update.py b/pkgs/applications/editors/vim/plugins/utils/update.py
index 369b90de4a3a..9ddf64f8c307 100755
--- a/pkgs/applications/editors/vim/plugins/utils/update.py
+++ b/pkgs/applications/editors/vim/plugins/utils/update.py
@@ -82,10 +82,14 @@ class VimEditor(pluginupdate.Editor):
             f.write(
                 textwrap.dedent(
                     """
-                { lib, buildVimPlugin, buildNeovimPlugin, fetchFromGitHub }:
-
-                final: prev:
                 {
+                  lib,
+                  buildVimPlugin,
+                  buildNeovimPlugin,
+                  fetchFromGitHub,
+                }:
+
+                final: prev: {
                 """
                 )
             )
@@ -97,7 +101,7 @@ class VimEditor(pluginupdate.Editor):
                     and plugin.commit != nvim_treesitter_rev
                 ):
                     self.nvim_treesitter_updated = True
-            f.write("\n}\n")
+            f.write("}\n")
         print(f"updated {outfile}")
 
     def plugin2nix(
