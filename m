From: "Matthieu C." <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] neovim-plugins-updater: 0.0.1
Date: Wed, 18 Sep 2024 21:24:05 +0000
Message-ID: <342884.patch.beece29647a1@nixpkgs.nixlore.dev>
In-Reply-To: <342884@nixpkgs.nixlore.dev>
References: <342884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342884/commits/beece29647a1a1ceac270baf7bdddfa5f793ab6c
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ne/neovim-plugins-updater/package.nix     | 25 +++++++++++++------
 .../ne/neovim-plugins-updater/pyproject.toml  | 18 +++++++++++++
 .../ne/neovim-plugins-updater/update.py       |  4 ++-
 pkgs/top-level/all-packages.nix               |  4 +++
 4 files changed, 42 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/by-name/ne/neovim-plugins-updater/pyproject.toml
 mode change 100644 => 100755 pkgs/by-name/ne/neovim-plugins-updater/update.py

diff --git a/pkgs/by-name/ne/neovim-plugins-updater/package.nix b/pkgs/by-name/ne/neovim-plugins-updater/package.nix
index c6a1373338cd..27d139307208 100644
--- a/pkgs/by-name/ne/neovim-plugins-updater/package.nix
+++ b/pkgs/by-name/ne/neovim-plugins-updater/package.nix
@@ -2,29 +2,38 @@
 , makeWrapper
 , python3Packages
 , lib
-, luarocks-package-updater
+, luarocks-packages-updater
 # , nix-prefetch-git
 , nix-prefetch-scripts
 # , luarocks-nix
 , lua5_1
+, pluginupdate
 }:
+let
+  path = lib.makeBinPath [
+  ];
+
+  attrs = builtins.fromTOML (builtins.readFile ./pyproject.toml);
+  pname = attrs.project.name;
+  inherit (attrs.project) version;
+in
 
 python3Packages.buildPythonApplication {
-  pname = "neovim-plugins-updater";
-  version = "0.1";
+  inherit pname version;
+  pyproject = true;
 
-  format = "other";
+  src = lib.cleanSource ./.;
 
   nativeBuildInputs = [
+    makeWrapper
     python3Packages.setuptools
-    python3Packages.wrapPython
   ];
   propagatedBuildInputs = [
     python3Packages.gitpython
-    (python3Packages.toPythonModule luarocks-package-updater)
+    (python3Packages.toPythonModule luarocks-packages-updater)
+
   ];
 
-  dontUnpack = true;
 
   #      --prefix PATH : "${path}"
   postFixup = ''
@@ -47,6 +56,6 @@ python3Packages.buildPythonApplication {
     export PYTHONPATH="maintainers/scripts/pluginupdate-py:$PYTHONPATH"
   '';
 
-  meta.mainProgram = "luarocks-packages-updater";
+  meta.mainProgram = "neovim-plugins-updater";
 }
 
diff --git a/pkgs/by-name/ne/neovim-plugins-updater/pyproject.toml b/pkgs/by-name/ne/neovim-plugins-updater/pyproject.toml
new file mode 100644
index 000000000000..0e350a2df01e
--- /dev/null
+++ b/pkgs/by-name/ne/neovim-plugins-updater/pyproject.toml
@@ -0,0 +1,18 @@
+[build-system]
+build-backend = "setuptools.build_meta"
+requires = [ "setuptools" ]
+
+[project]
+name = "neovim-plugins-updater"
+version = "0.0.1"
+description = """Module to update luarocks-based neovim plugins"""
+
+[project.urls]
+Homepage = "https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name/lu/neovim-plugins-updater"
+
+[project.scripts]
+neovim-plugins-updater = "updater:main"
+
+[tool.ruff]
+line-length = 120
+indent-width = 4
diff --git a/pkgs/by-name/ne/neovim-plugins-updater/update.py b/pkgs/by-name/ne/neovim-plugins-updater/update.py
old mode 100644
new mode 100755
index f875544c278c..d0e746bd8d56
--- a/pkgs/by-name/ne/neovim-plugins-updater/update.py
+++ b/pkgs/by-name/ne/neovim-plugins-updater/update.py
@@ -1,6 +1,8 @@
-
+#!/usr/bin/env python3
 
 import updater
+# --
+# import luarocks.updater
 
 INPUT_FILENAME = "pkgs/applications/editors/vim/plugins/neovim-luarocks-plugins.csv"
 # PKG_LIST = "maintainers/scripts/luarocks-packages.csv"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 09d644f76c64..2e5229bddde9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16430,6 +16430,10 @@ with pkgs;
     pluginupdate = ../../maintainers/scripts/pluginupdate-py;
   };
 
+  neovim-plugins-updater = callPackage ../by-name/ne/neovim-plugins-updater/package.nix {
+    pluginupdate = ../../maintainers/scripts/pluginupdate-py;
+  };
+
   luau = callPackage ../development/interpreters/luau { };
 
   lune = callPackage ../development/interpreters/lune { };
