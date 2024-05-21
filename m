From: "Valentin Gagarin" <valentin.gagarin@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/18] inline aliases
Date: Tue, 21 May 2024 14:08:13 +0000
Message-ID: <313408.patch.62c39797a6b2@nixpkgs.nixlore.dev>
In-Reply-To: <313408@nixpkgs.nixlore.dev>
References: <313408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313408/commits/62c39797a6b2b28aef1198ebb5b766c7bc31996a
X-GitHub-Login: alejandrosame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../collect-data/aliases.nix                  | 40 -------------
 .../collect-data/default.nix                  | 56 ++++++++++++++++++-
 2 files changed, 54 insertions(+), 42 deletions(-)
 delete mode 100644 doc/doc-support/python-interpreter-table/collect-data/aliases.nix

diff --git a/doc/doc-support/python-interpreter-table/collect-data/aliases.nix b/doc/doc-support/python-interpreter-table/collect-data/aliases.nix
deleted file mode 100644
index ea6df1b34571..000000000000
--- a/doc/doc-support/python-interpreter-table/collect-data/aliases.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-/* Look for aliases in the attrset `pkgs`.
-
-Two packages <attrname1> has and alias <attrname2> they return the same <table-fied-value> .
-
-The return type is an attrset with the following shape:
-
-```
-{
-  ${interpreterFieldValue} = { interpreter = [ <alias1> <alias2> ... ]] };
-  ....
-}
-```
-
-Example:
-
-```
-{
-  "CPython 3.10" = { aliases = [ "python310" ]; };
-  "CPython 3.11" = { aliases = [ "python3" "python311" ]; };
-  "PyPy 3.10" = { aliases = [ "pypy310" ]; };
-  ....
-}
-```
-*/
-{ lib, pkgs, excludeList }: let
-  inherit (lib.attrsets) filterAttrs foldlAttrs;
-  inherit (import ./nix/filters.nix { inherit lib; }) aliasFilterWithExcludes;
-
-  aliasFilter = aliasFilterWithExcludes excludeList;
-  aliases = filterAttrs (name: _: aliasFilter name) pkgs;
-
-  foldFn = (acc: name: value: let
-    interpreter = import ./nix/interpreterFieldValue.nix { python = value; };
-  in acc // {
-    ${interpreter} = {
-      aliases = (acc.${interpreter}.aliases or []) ++ [name];
-    };
-  });
-
-in foldlAttrs foldFn {} aliases
diff --git a/doc/doc-support/python-interpreter-table/collect-data/default.nix b/doc/doc-support/python-interpreter-table/collect-data/default.nix
index 003d7c8f7082..4318cc1e0370 100644
--- a/doc/doc-support/python-interpreter-table/collect-data/default.nix
+++ b/doc/doc-support/python-interpreter-table/collect-data/default.nix
@@ -1,18 +1,70 @@
 { pkgs, lib }:
 let
-  inherit (lib.attrsets) attrNames mapAttrsToList mergeAttrsList zipAttrsWith;
+  inherit (lib.attrsets)
+    attrNames
+    filterAttrs
+    foldlAttrs
+    mapAttrsToList
+    mergeAttrsList
+    zipAttrsWith
+    ;
   inherit (lib.lists) sortOn map naturalSort;
 
+  isPythonInterpreterName = name: (lib.strings.match "(pypy|python)([[:digit:]]*)" name) != null;
+  aliasFilterWithExcludes = excludeList: name:
+    isPythonInterpreterName name &&
+    ! builtins.elem name excludeList;
+
+  /* NB: About pkNames that don't follow the regular expression:
+    - `python-cosmopolitan` is not part of `pkgs.pythonInterpreters`.
+    - `_prebuilt` interpreters are used for bootstrapping internally.
+    - `python3Minimal` contains python packages, left behind conservatively.
+    - `rustpython` lacks `pythonVersion` and `implementation`.
+  */
+  interpreterFilter = aliasFilterWithExcludes [];
   interpreters = import ./interpreters.nix {
     inherit lib;
     inherit (pkgs) pythonInterpreters;
   };
+  /* Look for aliases in the attrset `pkgs`.
+
+  Two packages <attrname1> has and alias <attrname2> they return the same <table-fied-value> .
+
+  The return type is an attrset with the following shape:
+
+  ```
+  {
+    ${interpreterFieldValue} = { interpreter = [ <alias1> <alias2> ... ]] };
+    ....
+  }
+  ```
+
+  Example:
+
+  ```
+  {
+    "CPython 3.10" = { aliases = [ "python310" ]; };
+    "CPython 3.11" = { aliases = [ "python3" "python311" ]; };
+    "PyPy 3.10" = { aliases = [ "pypy310" ]; };
+    ....
+  }
+  ```
+  */
   aliases =
     let
       # Collect interpreter keys to be excluded from the aliases set
       excludeList = mapAttrsToList (_: value: value.attrname) interpreters;
+      aliasFilter = aliasFilterWithExcludes excludeList;
+      aliases' = filterAttrs (name: _: aliasFilter name) pkgs;
+      foldFn = (acc: name: value: let
+        interpreter = import ./nix/interpreterFieldValue.nix { python = value; };
+      in acc // {
+        ${interpreter} = {
+          aliases = (acc.${interpreter}.aliases or []) ++ [name];
+        };
+      });
     in
-    import ./aliases.nix { inherit pkgs lib excludeList; };
+    foldlAttrs foldFn {} aliases';
 
   #  Combine results from interpreters and aliases zipped by ${interpreterFieldValue}.
   tableData = zipAttrsWith (_: values: values) [ aliases interpreters ];
