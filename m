From: "Valentin Gagarin" <valentin.gagarin@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/18] simplify generating the interpreter name
Date: Tue, 21 May 2024 14:08:15 +0000
Message-ID: <313408.patch.31efe9155826@nixpkgs.nixlore.dev>
In-Reply-To: <313408@nixpkgs.nixlore.dev>
References: <313408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313408/commits/31efe9155826bdb193d163b94ff1a47f0765c4e7
X-GitHub-Login: alejandrosame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../collect-data/default.nix                  | 28 ++++++++++---------
 .../nix/interpreterFieldValue.nix             | 18 ------------
 2 files changed, 15 insertions(+), 31 deletions(-)
 delete mode 100644 doc/doc-support/python-interpreter-table/collect-data/nix/interpreterFieldValue.nix

diff --git a/doc/doc-support/python-interpreter-table/collect-data/default.nix b/doc/doc-support/python-interpreter-table/collect-data/default.nix
index 0f889740e831..9efa228d7cb0 100644
--- a/doc/doc-support/python-interpreter-table/collect-data/default.nix
+++ b/doc/doc-support/python-interpreter-table/collect-data/default.nix
@@ -13,6 +13,13 @@ let
   inherit (lib.lists) sortOn map naturalSort;
   inherit (lib.strings) hasInfix hasPrefix hasSuffix;
 
+  interpreterName = python:
+    let
+      cuteName = {
+        cpython = "CPython";
+        pypy = "PyPy";
+      };
+    in ''${cuteName.${python.implementation}} ${python.pythonVersion}'';
   isPythonInterpreterName = name: (lib.strings.match "(pypy|python)([[:digit:]]*)" name) != null;
   aliasFilterWithExcludes = excludeList: name:
     isPythonInterpreterName name &&
@@ -30,8 +37,8 @@ let
   The return type is an attrset with the following shape:
   ```
   {
-    ${interpreterFieldValue} = {
-      interpreter = ${interpreterFieldValue};
+    ${interpreterName} = {
+      interpreter = ${interpreterName};
       attrname = ${attrname};
     };
     ....
@@ -55,13 +62,8 @@ let
         pkgs.pythonInterpreters;
     in
     mapAttrs'
-    (name: value: let
-      interpreterFieldValue =
-        (import ./nix/interpreterFieldValue.nix { python = value; });
-    in nameValuePair
-      interpreterFieldValue
-      {
-        interpreter = interpreterFieldValue;
+    (name: value: nameValuePair (interpreterName value) {
+        interpreter = (interpreterName value);
         attrname = name;
       })
     interpreters';
@@ -73,7 +75,7 @@ let
 
   ```
   {
-    ${interpreterFieldValue} = { interpreter = [ <alias1> <alias2> ... ]] };
+    ${interpreterName} = { interpreter = [ <alias1> <alias2> ... ]] };
     ....
   }
   ```
@@ -96,7 +98,7 @@ let
       aliasFilter = aliasFilterWithExcludes excludeList;
       aliases' = filterAttrs (name: _: aliasFilter name) pkgs;
       foldFn = (acc: name: value: let
-        interpreter = import ./nix/interpreterFieldValue.nix { python = value; };
+        interpreter = interpreterName value;
       in acc // {
         ${interpreter} = {
           aliases = (acc.${interpreter}.aliases or []) ++ [name];
@@ -105,11 +107,11 @@ let
     in
     foldlAttrs foldFn {} aliases';
 
-  #  Combine results from interpreters and aliases zipped by ${interpreterFieldValue}.
+  #  Combine results from interpreters and aliases zipped by ${interpreterName}.
   tableData = zipAttrsWith (_: values: values) [ aliases interpreters ];
 
   /* Return a list of table rows as attrsets.
-    The table columns are ${attrname}, ${aliases} and ${interpreterFieldValue}.
+    The table columns are ${attrname}, ${aliases} and ${interpreterName}.
   */
   toRows = data:
     # For each key in the sorted list merge their previously zipped values.
diff --git a/doc/doc-support/python-interpreter-table/collect-data/nix/interpreterFieldValue.nix b/doc/doc-support/python-interpreter-table/collect-data/nix/interpreterFieldValue.nix
deleted file mode 100644
index d706680496a6..000000000000
--- a/doc/doc-support/python-interpreter-table/collect-data/nix/interpreterFieldValue.nix
+++ /dev/null
@@ -1,18 +0,0 @@
-/* Get interpreter table field value.
-
-Input:  Python attrset,
-Output:  (str) interpreter textual representation.
-*/
-{ python }:
- let
-  inherit (python) pythonVersion;
-
-  implementationCasing = {
-    cpython = "CPython";
-    pypy = "PyPy";
-  };
-
-  formattedImplementation =
-    implementationCasing.${python.implementation};
-
-in ''${formattedImplementation} ${pythonVersion}''
