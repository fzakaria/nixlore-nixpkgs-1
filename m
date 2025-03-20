From: "Adrien Faure" <adrien.faure@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] tree-sitter/update: run grammar tests during update process
Date: Thu, 20 Mar 2025 09:09:16 +0000
Message-ID: <391520.patch.a709b70b896d@nixpkgs.nixlore.dev>
In-Reply-To: <391520@nixpkgs.nixlore.dev>
References: <391520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391520/commits/a709b70b896da08daa942b76bb019e7c45780f23
X-GitHub-Login: adfaure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/parsing/tree-sitter/default.nix     |  1 +
 .../tools/parsing/tree-sitter/grammar.nix     | 20 +++++++++++
 .../tools/parsing/tree-sitter/update.nix      |  2 ++
 .../tools/parsing/tree-sitter/update_impl.py  | 33 +++++++++++++++++--
 4 files changed, 54 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/default.nix b/pkgs/development/tools/parsing/tree-sitter/default.nix
index c7ec3be0d4b2..a905bc9e5d7b 100644
--- a/pkgs/development/tools/parsing/tree-sitter/default.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/default.nix
@@ -77,6 +77,7 @@ let
           src = grammar.src or (fetchGrammar grammar);
           location = grammar.location or null;
           generate = grammar.generate or false;
+          broken = grammar.broken or false;
         };
       grammars' = import ./grammars { inherit lib; } // extraGrammars;
       grammars =
diff --git a/pkgs/development/tools/parsing/tree-sitter/grammar.nix b/pkgs/development/tools/parsing/tree-sitter/grammar.nix
index 9989975b018c..7c1511682365 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammar.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/grammar.nix
@@ -2,6 +2,7 @@
   stdenv,
   nodejs,
   tree-sitter,
+  writableTmpDirAsHomeHook,
   lib,
 }:
 
@@ -14,6 +15,7 @@
   src,
   location ? null,
   generate ? false,
+  broken ? false,
   ...
 }@args:
 
@@ -47,6 +49,21 @@ stdenv.mkDerivation (
         tree-sitter generate
       '';
 
+    doCheck = !broken;
+
+    nativeCheckInputs = [
+      # tree-sitter needs a writable home folder for the checkPhase
+      writableTmpDirAsHomeHook
+    ];
+
+    checkPhase = ''
+      runHook preCheck
+
+      ${lib.getExe tree-sitter} test
+
+      runHook postCheck
+    '';
+
     # When both scanner.{c,cc} exist, we should not link both since they may be the same but in
     # different languages. Just randomly prefer C++ if that happens.
     buildPhase = ''
@@ -71,6 +88,9 @@ stdenv.mkDerivation (
       fi
       runHook postInstall
     '';
+    meta = {
+      inherit broken;
+    };
   }
   // removeAttrs args [
     "language"
diff --git a/pkgs/development/tools/parsing/tree-sitter/update.nix b/pkgs/development/tools/parsing/tree-sitter/update.nix
index ac8b80ccaef7..54e190c7f324 100644
--- a/pkgs/development/tools/parsing/tree-sitter/update.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/update.nix
@@ -8,6 +8,7 @@
   coreutils,
   curl,
   xe,
+  tree-sitter,
 }:
 
 # Grammar list:
@@ -519,6 +520,7 @@ let
           curl = "${curl}/bin/curl";
           nix-prefetch-git = "${nix-prefetch-git}/bin/nix-prefetch-git";
           printf = "${coreutils}/bin/printf";
+          tree-sitter = "${lib.getExe tree-sitter}";
         };
         inherit
           knownTreeSitterOrgGrammarRepos
diff --git a/pkgs/development/tools/parsing/tree-sitter/update_impl.py b/pkgs/development/tools/parsing/tree-sitter/update_impl.py
index a53e1ee62c36..15a50568f516 100644
--- a/pkgs/development/tools/parsing/tree-sitter/update_impl.py
+++ b/pkgs/development/tools/parsing/tree-sitter/update_impl.py
@@ -3,6 +3,7 @@ import json
 import subprocess as sub
 import os
 import sys
+import tempfile
 from typing import Iterator, Any, Literal, TypedDict, Optional
 from tempfile import NamedTemporaryFile
 
@@ -14,13 +15,31 @@ bins: dict[str, Bin] = args["binaries"]
 mode: str = sys.argv[1]
 jsonArg: dict = json.loads(sys.argv[2])
 
-Args = Iterator[str]
+Args = Iterator[str] | [str]
 
 
 def log(msg: str) -> None:
     print(msg, file=sys.stderr)
 
 
+def check_grammar(data) -> bool:
+    path = data["path"]
+
+    with tempfile.TemporaryDirectory() as tmpdirname:
+        # Copy grammar to a temporary directory
+        run_cmd(["cp", "--no-preserve=mode,ownership", "-r", f"{path}/.", tmpdirname])
+
+        # Run the tree-sitter test command
+        test_result = sub.run(
+            [bins["tree-sitter"], "test"],
+            stdout=sub.PIPE,
+            cwd=tmpdirname
+        )
+
+        # Return True if the command succeeded, False otherwise
+        return test_result.returncode == 0
+
+
 def atomically_write(file_path: str, content: bytes) -> None:
     """atomically write the content into `file_path`"""
     with NamedTemporaryFile(
@@ -30,6 +49,8 @@ def atomically_write(file_path: str, content: bytes) -> None:
     ) as tmp:
         try:
             tmp.write(content)
+            # Add a final line to pass the editorconfig-checker
+            tmp.write("\n".encode())
             os.rename(
                 src=tmp.name,
                 dst=file_path
@@ -125,12 +146,20 @@ def fetchRepo() -> None:
                     version_rev=release
                 )
             )
+
+            # Load the data since we need the grammar path to execute the tests
+            data = json.loads(res)
+
+            if not check_grammar(data):
+                # Test the grammar with Tree-sitter and set the isBroken flag accordingly
+                data['broken'] = True
+
             atomically_write(
                 file_path=os.path.join(
                     outputDir,
                     f"{nixRepoAttrName}.json"
                 ),
-                content=res
+                content=json.dumps(data, indent=2).encode()
             )
         case _:
             sys.exit("input json must have `orga` and `repo` keys")
