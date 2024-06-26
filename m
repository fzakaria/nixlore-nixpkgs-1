From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.tree-sitter-grammars: init at 0.22.5
Date: Wed, 26 Jun 2024 18:10:36 +0000
Message-ID: <320783.r2141418442@nixpkgs.nixlore.dev>
In-Reply-To: <320783@nixpkgs.nixlore.dev>
References: <320783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320783#pullrequestreview-2141418442
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  What ngi-nix/ngipkgs#139 wants, is exposing Python bindings for multiple grammars to dev shells (original request)

As I said, I wasn't sure if it meant just tree-sitter, or if it meant python bindings.

> What this PR adds, is to give py-tree-sitter in nixpkgs the ability to load any/all grammars exposed through tree-sitter.builtGrammars as python bindings

No, it does not, I think? You aren't touching the py-tree-sitter package, nor are you using py-tree-sitter in your code.

> py-tree-sitter is indeed in nixpkgs, but you'll need to load a grammar to it before you can parse anything (usage)

Yes, that's the point I made, and you aren't adding support for it here.

All you would have needed to do is a small patch like:
```diff
From 12e830ed9a7bace1ef0df64ac088b0a4b309d8cd Mon Sep 17 00:00:00 2001
From: "Janik H." <janik@aq0.de>
Date: Wed, 26 Jun 2024 13:28:58 +0200
Subject: [PATCH] python3Packages.tree-sitter: add support for additional
 grammars

---
 pkgs/development/python-modules/tree-sitter/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tree-sitter/default.nix b/pkgs/development/python-modules/tree-sitter/default.nix
index fdaa03554433..0127b1518fa1 100644
--- a/pkgs/development/python-modules/tree-sitter/default.nix
+++ b/pkgs/development/python-modules/tree-sitter/default.nix
@@ -5,11 +5,12 @@
   pytestCheckHook,
   pythonOlder,
   setuptools,
-  tree-sitter-python,
-  tree-sitter-rust,
   tree-sitter-html,
   tree-sitter-javascript,
   tree-sitter-json,
+  tree-sitter-python,
+  tree-sitter-rust,
+  extraGrammars ? [ ]
 }:
 
 buildPythonPackage rec {
@@ -29,6 +30,8 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
+  dependencies = extraGrammars;
+
   nativeCheckInputs = [
     pytestCheckHook
     tree-sitter-python
-- 
2.45.1
```
(I'm not sure if the above example patch is the *best* way to do this, you might also want to craft your own python environment in `passthru` to avoid unnecessary recompiles (similar to what we are doing in [octodns](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/tools/networking/octodns/default.nix#L50))

Example usage would be:
```nix
let
  pkgs = import ./. { };
in pkgs.writers.writePython3Bin "tree-sitter-test.py" {
  libraries = [
    (pkgs.python3Packages.tree-sitter.override { extraGrammars = [
        pkgs.python3Packages.tree-sitter-javascript
      ];
    })
  ];
} ''
import tree_sitter_javascript as tsjavascript
from tree_sitter import Language, Parser

JS_LANGUAGE = Language(tsjavascript.language())
parser = Parser(JS_LANGUAGE)
tree = parser.parse(
  bytes("console.log('Hello World!');", "utf8")
)

cursor = tree.walk()
cursor.goto_first_child()
print(cursor.node.type)
''
```
> Please note that Python bindings exposed through official tree-sitter org (it's mostly distributed through one of the maintainers' personal Pypi account) on Pypi is incomplete, 24 as of me writing this. With our way, we can expose 100+ bindings readily available in nixpkgs

How can you be certain that your bindings work, you barely do any testing, there is a bunch of work going into this upstream to do this properly. And you are basically duplicating out of tree efforts like https://github.com/grantjenks/py-tree-sitter-languages, but with worse support and worse testing.
You can also just use `pkgs.python3Packages.tree-sitter-languages` instead of `pkgs.python3Packages.tree-sitter` in the example above (and replace the language and parser definition) and get access to *all* the languages.
We also don't need to depend on the wheels distributed through pypi, for example the tree-sitter-javascript package listed above, was built from source.
