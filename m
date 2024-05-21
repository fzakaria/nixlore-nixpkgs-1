From: "Valentin Gagarin" <valentin.gagarin@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/18] move everything into one file
Date: Tue, 21 May 2024 14:08:19 +0000
Message-ID: <313408.patch.40a49ab68f51@nixpkgs.nixlore.dev>
In-Reply-To: <313408@nixpkgs.nixlore.dev>
References: <313408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313408/commits/40a49ab68f51fb91ac75f3f6615fa65384c4e553
X-GitHub-Login: alejandrosame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../collect-data/default.nix                  | 133 ---------------
 .../python-interpreter-table/default.nix      | 151 ++++++++++++++++--
 2 files changed, 137 insertions(+), 147 deletions(-)
 delete mode 100644 doc/doc-support/python-interpreter-table/collect-data/default.nix

diff --git a/doc/doc-support/python-interpreter-table/collect-data/default.nix b/doc/doc-support/python-interpreter-table/collect-data/default.nix
deleted file mode 100644
index b93ecdf67360..000000000000
--- a/doc/doc-support/python-interpreter-table/collect-data/default.nix
+++ /dev/null
@@ -1,133 +0,0 @@
-{ pkgs, lib }:
-let
-  inherit (lib.attrsets)
-    attrNames
-    filterAttrs
-    foldlAttrs
-    mapAttrs'
-    mapAttrsToList
-    mergeAttrsList
-    nameValuePair
-    zipAttrsWith
-    ;
-  inherit (lib.lists) sortOn map naturalSort;
-  inherit (lib.strings) hasInfix hasPrefix hasSuffix;
-
-  interpreterName = python:
-    let
-      cuteName = {
-        cpython = "CPython";
-        pypy = "PyPy";
-      };
-    in ''${cuteName.${python.implementation}} ${python.pythonVersion}'';
-
-  isPythonInterpreter = name:
-    /* NB: Package names that don't follow the regular expression:
-      - `python-cosmopolitan` is not part of `pkgs.pythonInterpreters`.
-      - `_prebuilt` interpreters are used for bootstrapping internally.
-      - `python3Minimal` contains python packages, left behind conservatively.
-      - `rustpython` lacks `pythonVersion` and `implementation`.
-    */
-    (lib.strings.match "(pypy|python)([[:digit:]]*)" name) != null;
-
-  isAlias = excludeList: name:
-    isPythonInterpreter name && ! builtins.elem name excludeList;
-
-  /* Collect Python interpreters from attrset `pkgs.pythonInterpreters`.
-
-  The return type is an attrset with the following shape:
-  ```
-  {
-    ${interpreterName} = {
-      interpreter = ${interpreterName};
-      attrname = ${attrname};
-    };
-    ....
-  }
-  ```
-
-  Example:
-
-  ```
-  {
-    "CPython 3.10" = { attrname = "python310"; };
-    "PyPy 3.10" = { attrname = "pypy310"; };
-    ....
-  }
-  ```
-  */
-  interpreters =
-    let
-      filtered = filterAttrs (name: _: isPythonInterpreter name) pkgs.pythonInterpreters;
-    in
-    mapAttrs'
-      (name: value: { name = interpreterName value; value = { attrname = name; }; })
-      filtered;
-  /* Look for aliases in the attrset `pkgs`.
-
-  Two packages <attrname1> has and alias <attrname2> they return the same <table-fied-value> .
-
-  The return type is an attrset with the following shape:
-
-  ```
-  {
-    ${interpreterName} = { interpreter = [ <alias1> <alias2> ... ]] };
-    ....
-  }
-  ```
-
-  Example:
-
-  ```
-  {
-    "CPython 3.10" = { aliases = [ "python310" ]; };
-    "CPython 3.11" = { aliases = [ "python3" "python311" ]; };
-    "PyPy 3.10" = { aliases = [ "pypy310" ]; };
-    ....
-  }
-  ```
-  */
-  aliases =
-    let
-      # Collect interpreter keys to be excluded from the aliases set
-      excludeList = mapAttrsToList (_: value: value.attrname) interpreters;
-      filtered = filterAttrs (name: _: isAlias excludeList name) pkgs;
-      collectAliases = (acc: name: value:
-        let
-          interpreter = interpreterName value;
-        in acc // {
-          ${interpreter} = {
-            aliases = (acc.${interpreter}.aliases or []) ++ [name];
-          };
-        });
-    in
-    foldlAttrs collectAliases {} filtered;
-
-  /*
-  Combine results from interpreters and aliases:
-  {
-    "CPython 3.10" = { aliases = [ ]; attrname = [ "python310" ]; };
-    "CPython 3.11" = { aliases = [ "python3" ]; attrname = [ "python311" ]; };
-  }
-  */
-  result = zipAttrsWith (_: values: mergeAttrsList values) [ aliases interpreters ];
-
-  /*
-  Return a list of table rows as attrsets, sorted by interpreter name and version:
-  [
-    { attrname = "python310"; aliases = [ ]; interpreter = "CPython 3.10"; }
-    { attrname = "python311"; aliases = [ "python3" ]; interpreter = "CPython 3.11"; }
-  ]
-  */
-  toRows = data:
-    map (interpreter:
-      {
-        aliases = join ", " data.${interpreter}.aliases or [];
-        inherit (data.${interpreter}) attrname;
-        inherit interpreter;
-      }
-    ) (naturalSort (attrNames data));
-
-  join = lib.strings.concatStringsSep;
-in
-toRows result
diff --git a/doc/doc-support/python-interpreter-table/default.nix b/doc/doc-support/python-interpreter-table/default.nix
index b0312fef0389..3ec0d5676f57 100644
--- a/doc/doc-support/python-interpreter-table/default.nix
+++ b/doc/doc-support/python-interpreter-table/default.nix
@@ -1,25 +1,148 @@
-# From this folder, run with:
-#   `nix-build .`
+# For debugging, run from this directory:
+#     nix-build .
 { pkgs ? (import ../../.. { config = {}; overlays = []; }) }:
 let
-  inherit (pkgs.lib) getBin;
-  inherit (pkgs.lib.lists) map;
-  inherit (pkgs.lib.strings) concatStringsSep toJSON;
+  lib = pkgs.lib;
+  inherit (lib.attrsets)
+    attrNames
+    filterAttrs
+    foldlAttrs
+    mapAttrs'
+    mapAttrsToList
+    mergeAttrsList
+    zipAttrsWith
+    ;
+  inherit (lib.lists) naturalSort;
+  inherit (lib.strings) toJSON;
 
-  data = pkgs.writeText "python-interpreter-table.md"
-    (toJSON (import ./collect-data { inherit pkgs; inherit (pkgs) lib; }));
+  interpreterName = python:
+    let
+      cuteName = {
+        cpython = "CPython";
+        pypy = "PyPy";
+      };
+    in ''${cuteName.${python.implementation}} ${python.pythonVersion}'';
 
-in pkgs.runCommand "python-table-md" {
-    EXTRA_PATH = with pkgs; lib.makeBinPath [ jq unixtools.column ];
-    inherit data;
-  } ''
+  isPythonInterpreter = name:
+    /* NB: Package names that don't follow the regular expression:
+      - `python-cosmopolitan` is not part of `pkgs.pythonInterpreters`.
+      - `_prebuilt` interpreters are used for bootstrapping internally.
+      - `python3Minimal` contains python packages, left behind conservatively.
+      - `rustpython` lacks `pythonVersion` and `implementation`.
+    */
+    (lib.strings.match "(pypy|python)([[:digit:]]*)" name) != null;
+
+  isAlias = excludeList: name:
+    isPythonInterpreter name && ! builtins.elem name excludeList;
+
+  /* Collect Python interpreters from attrset `pkgs.pythonInterpreters`.
+
+  The return type is an attrset with the following shape:
+  ```
+  {
+    ${interpreterName} = {
+      interpreter = ${interpreterName};
+      attrname = ${attrname};
+    };
+    ....
+  }
+  ```
+
+  Example:
+
+  ```
+  {
+    "CPython 3.10" = { attrname = "python310"; };
+    "PyPy 3.10" = { attrname = "pypy310"; };
+    ....
+  }
+  ```
+  */
+  interpreters =
+    let
+      filtered = filterAttrs (name: _: isPythonInterpreter name) pkgs.pythonInterpreters;
+    in
+    mapAttrs'
+      (name: value: { name = interpreterName value; value = { attrname = name; }; })
+      filtered;
+  /* Look for aliases in the attrset `pkgs`.
+
+  Two packages <attrname1> has and alias <attrname2> they return the same <table-fied-value> .
+
+  The return type is an attrset with the following shape:
+
+  ```
+  {
+    ${interpreterName} = { interpreter = [ <alias1> <alias2> ... ]] };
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
+  aliases =
+    let
+      # Collect interpreter keys to be excluded from the aliases set
+      excludeList = mapAttrsToList (_: value: value.attrname) interpreters;
+      filtered = filterAttrs (name: _: isAlias excludeList name) pkgs;
+      collectAliases = (acc: name: value:
+        let
+          interpreter = interpreterName value;
+        in acc // {
+          ${interpreter} = {
+            aliases = (acc.${interpreter}.aliases or []) ++ [name];
+          };
+        });
+    in
+    foldlAttrs collectAliases {} filtered;
+
+  /*
+  Combine results from interpreters and aliases:
+  {
+    "CPython 3.10" = { aliases = [ ]; attrname = [ "python310" ]; };
+    "CPython 3.11" = { aliases = [ "python3" ]; attrname = [ "python311" ]; };
+  }
+  */
+  result = zipAttrsWith (_: values: mergeAttrsList values) [ aliases interpreters ];
+
+  /*
+  Return a list of table rows as attrsets, sorted by interpreter name and version:
+  [
+    { attrname = "python310"; aliases = [ ]; interpreter = "CPython 3.10"; }
+    { attrname = "python311"; aliases = [ "python3" ]; interpreter = "CPython 3.11"; }
+  ]
+  */
+  toRows = data:
+    map (interpreter:
+      {
+        aliases = join ", " data.${interpreter}.aliases or [];
+        inherit (data.${interpreter}) attrname;
+        inherit interpreter;
+      }
+    ) (naturalSort (attrNames data));
+
+  join = lib.strings.concatStringsSep;
+in
+pkgs.runCommand "python-table-md" {
+  EXTRA_PATH = with pkgs; lib.makeBinPath [ jq unixtools.column ];
+  data = toJSON (toRows result);
+} ''
   export PATH=$PATH:$EXTRA_PATH
   cat > $out << EOF
   | Package | Aliases | Interpeter |
-  |-|-|-|
+  |---------|---------|------------|
   EOF
-  cat $data \
+  echo $data \
     | jq --raw-output '(.[] | [.attrname, .aliases, .interpreter]) | @tsv' -- \
     | column -t -s$'\t' -o ' | ' \
     | awk '{print "| "$0" |"}' >> $out
-  ''
+''
