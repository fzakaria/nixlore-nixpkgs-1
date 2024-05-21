From: "Valentin Gagarin" <valentin.gagarin@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/18] inline interpreters
Date: Tue, 21 May 2024 14:08:14 +0000
Message-ID: <313408.patch.0ed1644d7bce@nixpkgs.nixlore.dev>
In-Reply-To: <313408@nixpkgs.nixlore.dev>
References: <313408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313408/commits/0ed1644d7bcecafb6ed7db8b9ce6f19083f768d6
X-GitHub-Login: alejandrosame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../collect-data/default.nix                  | 47 +++++++++++++++++--
 .../collect-data/interpreters.nix             | 44 -----------------
 2 files changed, 43 insertions(+), 48 deletions(-)
 delete mode 100644 doc/doc-support/python-interpreter-table/collect-data/interpreters.nix

diff --git a/doc/doc-support/python-interpreter-table/collect-data/default.nix b/doc/doc-support/python-interpreter-table/collect-data/default.nix
index 4318cc1e0370..0f889740e831 100644
--- a/doc/doc-support/python-interpreter-table/collect-data/default.nix
+++ b/doc/doc-support/python-interpreter-table/collect-data/default.nix
@@ -4,11 +4,14 @@ let
     attrNames
     filterAttrs
     foldlAttrs
+    mapAttrs'
     mapAttrsToList
     mergeAttrsList
+    nameValuePair
     zipAttrsWith
     ;
   inherit (lib.lists) sortOn map naturalSort;
+  inherit (lib.strings) hasInfix hasPrefix hasSuffix;
 
   isPythonInterpreterName = name: (lib.strings.match "(pypy|python)([[:digit:]]*)" name) != null;
   aliasFilterWithExcludes = excludeList: name:
@@ -22,10 +25,46 @@ let
     - `rustpython` lacks `pythonVersion` and `implementation`.
   */
   interpreterFilter = aliasFilterWithExcludes [];
-  interpreters = import ./interpreters.nix {
-    inherit lib;
-    inherit (pkgs) pythonInterpreters;
-  };
+  /* Collect Python interpreters from attrset `pkgs.pythonInterpreters`.
+
+  The return type is an attrset with the following shape:
+  ```
+  {
+    ${interpreterFieldValue} = {
+      interpreter = ${interpreterFieldValue};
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
+    "CPython 3.10" = { interpreter = "CPython 3.10"; attrname = "python310"; };
+    "PyPy 3.10" = { interpreter = "PyPy 3.10"; attrname = "pypy310"; };
+    ....
+  }
+  ```
+  */
+  interpreters =
+    let
+      interpreters' = filterAttrs
+        (name: _: interpreterFilter name)
+        pkgs.pythonInterpreters;
+    in
+    mapAttrs'
+    (name: value: let
+      interpreterFieldValue =
+        (import ./nix/interpreterFieldValue.nix { python = value; });
+    in nameValuePair
+      interpreterFieldValue
+      {
+        interpreter = interpreterFieldValue;
+        attrname = name;
+      })
+    interpreters';
   /* Look for aliases in the attrset `pkgs`.
 
   Two packages <attrname1> has and alias <attrname2> they return the same <table-fied-value> .
diff --git a/doc/doc-support/python-interpreter-table/collect-data/interpreters.nix b/doc/doc-support/python-interpreter-table/collect-data/interpreters.nix
deleted file mode 100644
index eea0fa6ad840..000000000000
--- a/doc/doc-support/python-interpreter-table/collect-data/interpreters.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-/* Collect Python interpreters from attrset `pkgs.pythonInterpreters`.
-
-The return type is an attrset with the following shape:
-```
-{
-  ${interpreterFieldValue} = {
-    interpreter = ${interpreterFieldValue};
-    attrname = ${attrname};
-  };
-  ....
-}
-```
-
-Example:
-
-```
-{
-  "CPython 3.10" = { interpreter = "CPython 3.10"; attrname = "python310"; };
-  "PyPy 3.10" = { interpreter = "PyPy 3.10"; attrname = "pypy310"; };
-  ....
-}
-```
-*/
-{ lib, pythonInterpreters }: let
-  inherit (lib.attrsets) filterAttrs mapAttrs' nameValuePair;
-  inherit (lib.strings) hasInfix hasPrefix hasSuffix;
-
-  inherit (import ./nix/filters.nix { inherit lib; }) interpreterFilter;
-
-  interpreters = filterAttrs
-    (name: _: interpreterFilter name)
-    pythonInterpreters;
-
-in mapAttrs'
-    (name: value: let
-      interpreterFieldValue =
-        (import ./nix/interpreterFieldValue.nix { python = value; });
-    in nameValuePair
-      interpreterFieldValue
-      {
-        interpreter = interpreterFieldValue;
-        attrname = name;
-      })
-    interpreters
