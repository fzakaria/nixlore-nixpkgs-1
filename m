From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] vimPluginsUpdater: disable buildNeovimPlugin by default
Date: Mon, 19 May 2025 12:20:25 +0000
Message-ID: <408700.patch.0862b7ff8ca8@nixpkgs.nixlore.dev>
In-Reply-To: <408700@nixpkgs.nixlore.dev>
References: <408700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408700/commits/0862b7ff8ca8787f9e03df9913e0bb4b9d6e2db2
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`buildNeovimPlugin` ignores vim directories such as `plugin` which might
still be helpful

ref: #407318
---
 .../editors/vim/plugins/utils/update.py       | 19 ++-----------------
 1 file changed, 2 insertions(+), 17 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/utils/update.py b/pkgs/applications/editors/vim/plugins/utils/update.py
index 40d2c08fcefa..7307ec5c82e1 100755
--- a/pkgs/applications/editors/vim/plugins/utils/update.py
+++ b/pkgs/applications/editors/vim/plugins/utils/update.py
@@ -58,22 +58,6 @@ class VimEditor(pluginupdate.Editor):
             timeout=10,
         )
 
-        GET_PLUGINS_LUA = """
-        with import <localpkgs> {};
-        lib.attrNames lua51Packages"""
-        log.debug("Loading list of lua plugins...")
-        luaPlugins = run_nix_expr(GET_PLUGINS_LUA, self.nixpkgs, timeout=30)
-
-        def _isNeovimPlugin(plug: pluginupdate.Plugin) -> bool:
-            """
-            Whether it's a neovim-only plugin
-            We can check if it's available in lua packages
-            """
-            if plug.normalized_name in luaPlugins:
-                log.debug("%s is a neovim plugin", plug)
-                return True
-            return False
-
         with open(outfile, "w+") as f:
             log.debug("Writing to %s", outfile)
             f.write(HEADER)
@@ -92,7 +76,8 @@ class VimEditor(pluginupdate.Editor):
                 )
             )
             for pdesc, plugin in plugins:
-                content = self.plugin2nix(pdesc, plugin, _isNeovimPlugin(plugin))
+                # don't use "buildNeovimPlugin" by default anymore
+                content = self.plugin2nix(pdesc, plugin, False)
                 f.write(content)
                 if (
                     plugin.name == "nvim-treesitter"
