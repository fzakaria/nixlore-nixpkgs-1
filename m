From: "Matthieu C." <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] fixup
Date: Wed, 18 Sep 2024 21:24:06 +0000
Message-ID: <342884.patch.1b9632e4e315@nixpkgs.nixlore.dev>
In-Reply-To: <342884@nixpkgs.nixlore.dev>
References: <342884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342884/commits/1b9632e4e31523fb029d9fd4932043950ad40504
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wip

wip
---
 .../scripts/pluginupdate-py/pluginupdate.py   |  2 +-
 .../editors/vim/plugins/default.nix           |  7 ++++
 .../lu/luarocks-packages-updater/package.nix  |  6 +++-
 .../ne/neovim-plugins-updater/package.nix     | 11 +++----
 .../ne/neovim-plugins-updater/update.py       | 25 --------------
 .../ne/neovim-plugins-updater/updater.py      | 33 +++++++++++++++++++
 pkgs/development/lua-modules/updater/.flake8  |  8 -----
 7 files changed, 51 insertions(+), 41 deletions(-)
 delete mode 100755 pkgs/by-name/ne/neovim-plugins-updater/update.py
 create mode 100755 pkgs/by-name/ne/neovim-plugins-updater/updater.py
 delete mode 100644 pkgs/development/lua-modules/updater/.flake8

diff --git a/maintainers/scripts/pluginupdate-py/pluginupdate.py b/maintainers/scripts/pluginupdate-py/pluginupdate.py
index afe60069dd29..858ab9eb8686 100644
--- a/maintainers/scripts/pluginupdate-py/pluginupdate.py
+++ b/maintainers/scripts/pluginupdate-py/pluginupdate.py
@@ -367,7 +367,7 @@ class Editor:
         cache_file: Optional[str] = None,
     ):
         log.debug("get_plugins:", get_plugins)
-        self.name = name
+        self.name = name  # used to generate the default attribute names
         self.root = root
         self.get_plugins = get_plugins
         self.default_in = default_in or root.joinpath(f"{name}-plugin-names")
diff --git a/pkgs/applications/editors/vim/plugins/default.nix b/pkgs/applications/editors/vim/plugins/default.nix
index fd821bbec970..9970fdacf83e 100644
--- a/pkgs/applications/editors/vim/plugins/default.nix
+++ b/pkgs/applications/editors/vim/plugins/default.nix
@@ -18,6 +18,13 @@ let
     inherit (neovimUtils) buildNeovimPlugin;
   };
 
+  # neovim plugins that are generated via the
+  # pkgs/applications/editors/neovim/generated-plugins.nix
+  neovimPlugins =  callPackage ../../teto/neovim/generated-plugins.nix {
+    inherit buildVimPlugin;
+    inherit (neovimUtils) buildNeovimPlugin;
+  };
+
   # TL;DR
   # * Add your plugin to ./vim-plugin-names
   # * run ./update.py
diff --git a/pkgs/by-name/lu/luarocks-packages-updater/package.nix b/pkgs/by-name/lu/luarocks-packages-updater/package.nix
index 0659cd25aaf8..9937b2503c09 100644
--- a/pkgs/by-name/lu/luarocks-packages-updater/package.nix
+++ b/pkgs/by-name/lu/luarocks-packages-updater/package.nix
@@ -9,7 +9,9 @@
 let
 
   path = lib.makeBinPath [
-    nix nix-prefetch-scripts luarocks-nix
+    nix
+    nix-prefetch-scripts
+    luarocks-nix
   ];
 
   attrs = builtins.fromTOML (builtins.readFile ./pyproject.toml);
@@ -29,6 +31,8 @@ python3Packages.buildPythonApplication {
 
   dependencies = [
     python3Packages.gitpython
+    nix
+    nix-prefetch-scripts
   ];
 
   postFixup = ''
diff --git a/pkgs/by-name/ne/neovim-plugins-updater/package.nix b/pkgs/by-name/ne/neovim-plugins-updater/package.nix
index 27d139307208..921865f9376b 100644
--- a/pkgs/by-name/ne/neovim-plugins-updater/package.nix
+++ b/pkgs/by-name/ne/neovim-plugins-updater/package.nix
@@ -3,14 +3,12 @@
 , python3Packages
 , lib
 , luarocks-packages-updater
-# , nix-prefetch-git
-, nix-prefetch-scripts
-# , luarocks-nix
-, lua5_1
 , pluginupdate
+, luarocks-nix
 }:
 let
   path = lib.makeBinPath [
+    luarocks-nix
   ];
 
   attrs = builtins.fromTOML (builtins.readFile ./pyproject.toml);
@@ -31,7 +29,6 @@ python3Packages.buildPythonApplication {
   propagatedBuildInputs = [
     python3Packages.gitpython
     (python3Packages.toPythonModule luarocks-packages-updater)
-
   ];
 
 
@@ -39,7 +36,9 @@ python3Packages.buildPythonApplication {
   postFixup = ''
     echo "pluginupdate folder ${pluginupdate}"
     wrapProgram $out/bin/neovim-plugins-updater \
-     --prefix PYTHONPATH : "${pluginupdate}"
+     --prefix PYTHONPATH : "${pluginupdate}" \
+     --prefix PATH : "${path}"
+
   '';
 
   # installPhase =
diff --git a/pkgs/by-name/ne/neovim-plugins-updater/update.py b/pkgs/by-name/ne/neovim-plugins-updater/update.py
deleted file mode 100755
index d0e746bd8d56..000000000000
--- a/pkgs/by-name/ne/neovim-plugins-updater/update.py
+++ /dev/null
@@ -1,25 +0,0 @@
-#!/usr/bin/env python3
-
-import updater
-# --
-# import luarocks.updater
-
-INPUT_FILENAME = "pkgs/applications/editors/vim/plugins/neovim-luarocks-plugins.csv"
-# PKG_LIST = "maintainers/scripts/luarocks-packages.csv"
-
-def main():
-    # editor = LuaEditor(
-    #     "lua",
-    #     ROOT,
-    #     "",
-    #     default_in=INPUT_FILENAME,
-    #     default_out=GENERATED_NIXFILE,
-    # )
-    #
-    # editor.run()
-
-    print("ttoto")
-
-if __name__ == "__main__":
-    main()
-
diff --git a/pkgs/by-name/ne/neovim-plugins-updater/updater.py b/pkgs/by-name/ne/neovim-plugins-updater/updater.py
new file mode 100755
index 000000000000..bc5534194c34
--- /dev/null
+++ b/pkgs/by-name/ne/neovim-plugins-updater/updater.py
@@ -0,0 +1,33 @@
+#!/usr/bin/env python3
+
+import updater
+import inspect
+
+import os
+from pathlib import Path
+
+# --
+# import luarocks.updater
+
+INPUT_FILENAME = "pkgs/applications/editors/vim/plugins/neovim-luarocks-plugins.csv"
+# PKG_LIST = "maintainers/scripts/luarocks-packages.csv"
+GENERATED_NIXFILE = "pkgs/applications/editors/neovim/generated-plugins.nix"
+
+ROOT = Path(os.path.dirname(os.path.abspath(inspect.getfile(inspect.currentframe())))).parent.parent  # type: ignore
+
+
+def main():
+    editor = LuaEditor(
+        "neovim",
+        ROOT,
+        "",
+        default_in=INPUT_FILENAME,
+        default_out=GENERATED_NIXFILE,
+    )
+
+    editor.run()
+
+
+if __name__ == "__main__":
+    main()
+
diff --git a/pkgs/development/lua-modules/updater/.flake8 b/pkgs/development/lua-modules/updater/.flake8
deleted file mode 100644
index 7ad3e937c9a5..000000000000
--- a/pkgs/development/lua-modules/updater/.flake8
+++ /dev/null
@@ -1,8 +0,0 @@
-[flake8]
-# E111 => 4 spaces tabs
-# don't let spaces else it is not recognized
-# E123 buggy
-ignore =
-	E501,E265,E402
-
-max-line-length = 120
