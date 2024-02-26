From: =?utf-8?q?Christian_K=C3=B6gler?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neovim: bundle treesitter parser for wrapper
Date: Mon, 26 Feb 2024 21:55:23 +0000
Message-ID: <291678.patch.0a63151d8498@nixpkgs.nixlore.dev>
In-Reply-To: <291678@nixpkgs.nixlore.dev>
References: <291678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291678/commits/0a63151d8498bf753fed3889924347c07d54948b
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/neovim/default.nix  | 17 +------
 .../editors/neovim/treesitter-parsers.nix     | 24 ----------
 .../neovim/update-treesitter-parsers.py       | 46 -------------------
 pkgs/applications/editors/neovim/wrapper.nix  | 13 ++++++
 4 files changed, 15 insertions(+), 85 deletions(-)
 delete mode 100644 pkgs/applications/editors/neovim/treesitter-parsers.nix
 delete mode 100755 pkgs/applications/editors/neovim/update-treesitter-parsers.py

diff --git a/pkgs/applications/editors/neovim/default.nix b/pkgs/applications/editors/neovim/default.nix
index aa5b007c4d1b..9cdb242743c1 100644
--- a/pkgs/applications/editors/neovim/default.nix
+++ b/pkgs/applications/editors/neovim/default.nix
@@ -3,9 +3,7 @@
 , unibilium, gperf
 , libvterm-neovim
 , tree-sitter
-, fetchurl
 , buildPackages
-, treesitter-parsers ? import ./treesitter-parsers.nix { inherit fetchurl; }
 , CoreServices
 , fixDarwinDylibNames
 , glibcLocales ? null, procps ? null
@@ -86,7 +84,7 @@ in {
 
     dontFixCmake = true;
 
-    inherit lua treesitter-parsers;
+    inherit lua;
 
     buildInputs = [
       gperf
@@ -162,18 +160,7 @@ in {
       )
     '' + lib.optionalString stdenv.isDarwin ''
       substituteInPlace src/nvim/CMakeLists.txt --replace "    util" ""
-    '' + ''
-      mkdir -p $out/lib/nvim/parser
-    '' + lib.concatStrings (lib.mapAttrsToList
-      (language: src: ''
-        ln -s \
-          ${tree-sitter.buildGrammar {
-            inherit language src;
-            version = "neovim-${finalAttrs.version}";
-          }}/parser \
-          $out/lib/nvim/parser/${language}.so
-      '')
-      finalAttrs.treesitter-parsers);
+    '';
 
     shellHook=''
       export VIMRUNTIME=$PWD/runtime
diff --git a/pkgs/applications/editors/neovim/treesitter-parsers.nix b/pkgs/applications/editors/neovim/treesitter-parsers.nix
deleted file mode 100644
index d36f8bda8542..000000000000
--- a/pkgs/applications/editors/neovim/treesitter-parsers.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{ fetchurl }:
-
-{
-  c = fetchurl {
-    url = "https://github.com/tree-sitter/tree-sitter-c/archive/v0.20.2.tar.gz";
-    hash = "sha256:af66fde03feb0df4faf03750102a0d265b007e5d957057b6b293c13116a70af2";
-  };
-  lua = fetchurl {
-    url = "https://github.com/MunifTanjim/tree-sitter-lua/archive/v0.0.14.tar.gz";
-    hash = "sha256:930d0370dc15b66389869355c8e14305b9ba7aafd36edbfdb468c8023395016d";
-  };
-  vim = fetchurl {
-    url = "https://github.com/neovim/tree-sitter-vim/archive/v0.3.0.tar.gz";
-    hash = "sha256:403acec3efb7cdb18ff3d68640fc823502a4ffcdfbb71cec3f98aa786c21cbe2";
-  };
-  vimdoc = fetchurl {
-    url = "https://github.com/neovim/tree-sitter-vimdoc/archive/v2.0.0.tar.gz";
-    hash = "sha256:1ff8f4afd3a9599dd4c3ce87c155660b078c1229704d1a254433e33794b8f274";
-  };
-  query = fetchurl {
-    url = "https://github.com/nvim-treesitter/tree-sitter-query/archive/v0.1.0.tar.gz";
-    hash = "sha256:e2b806f80e8bf1c4f4e5a96248393fe6622fc1fc6189d6896d269658f67f914c";
-  };
-}
diff --git a/pkgs/applications/editors/neovim/update-treesitter-parsers.py b/pkgs/applications/editors/neovim/update-treesitter-parsers.py
deleted file mode 100755
index 27260ca64917..000000000000
--- a/pkgs/applications/editors/neovim/update-treesitter-parsers.py
+++ /dev/null
@@ -1,46 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i python3 -p python3
-
-import re
-import subprocess
-from pathlib import Path
-
-parsers = {}
-dir = Path(__file__).parent
-regex = re.compile(r"^set\(TREESITTER_([A-Z_]+)_(URL|SHA256)\s+([^ \)]+)\s*\)\s*$")
-
-src = subprocess.check_output(
-    [
-        "nix-build",
-        dir.parent.parent.parent.parent,
-        "-A",
-        "neovim-unwrapped.src",
-        "--no-out-link",
-    ],
-    text=True,
-).strip()
-
-for line in open(f"{src}/cmake.deps/CMakeLists.txt"):
-    m = regex.fullmatch(line)
-    if m is None:
-        continue
-
-    lang = m[1].lower()
-    ty = m[2]
-    val = m[3]
-
-    if not lang in parsers:
-        parsers[lang] = {}
-    parsers[lang][ty] = val
-
-with open(dir / "treesitter-parsers.nix", "w") as f:
-    f.write("{ fetchurl }:\n\n{\n")
-    for lang, src in parsers.items():
-        f.write(
-            f"""  {lang} = fetchurl {{
-    url = "{src["URL"]}";
-    hash = "sha256:{src["SHA256"]}";
-  }};
-"""
-        )
-    f.write("}\n")
diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
index 3ff760b21885..12d457653a6e 100644
--- a/pkgs/applications/editors/neovim/wrapper.nix
+++ b/pkgs/applications/editors/neovim/wrapper.nix
@@ -8,6 +8,7 @@
 , vimUtils
 , perl
 , lndir
+, vimPlugins
 }:
 
 neovim-unwrapped:
@@ -38,6 +39,7 @@ let
     , luaRcContent ? ""
     # entry to load in packpath
     , packpathDirs
+    , treesitterParsers ? [ ]
     , ...
   }:
   assert withPython2 -> throw "Python2 support has been removed from the neovim wrapper, please remove withPython2 and python2Env.";
@@ -153,6 +155,17 @@ let
         fi
         rm "${placeholder "out"}/bin/nvim-wrapper"
       '')
+      + ''
+        mkdir -p $out/lib/nvim/parser
+      '' + (lib.concatMapStrings
+       (language: ''
+         ln -fs \
+           ${vimPlugins.nvim-treesitter-parsers.${language}}/parser/${language}.so \
+           $out/lib/nvim/parser/${language}.so
+       '')
+       (treesitterParsers
+       # https://github.com/NixOS/nixpkgs/pull/227159
+       ++ [ "c" "lua" "vim" "vimdoc" "query" ]))
       + ''
         rm $out/bin/nvim
         touch $out/rplugin.vim
