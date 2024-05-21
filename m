From: "Valentin Gagarin" <valentin.gagarin@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/18] pkgKey -> attrname
Date: Tue, 21 May 2024 14:08:10 +0000
Message-ID: <313408.patch.6139066f96cc@nixpkgs.nixlore.dev>
In-Reply-To: <313408@nixpkgs.nixlore.dev>
References: <313408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313408/commits/6139066f96cc15505a5349f84f4aecb9a4763b0d
X-GitHub-Login: alejandrosame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-interpreter-table/collect-data/aliases.nix  |  2 +-
 .../python-interpreter-table/collect-data/default.nix  |  4 ++--
 .../collect-data/interpreters.nix                      |  8 ++++----
 .../collect-data/nix/filters.nix                       | 10 +++++-----
 4 files changed, 12 insertions(+), 12 deletions(-)

diff --git a/doc/doc-support/python-interpreter-table/collect-data/aliases.nix b/doc/doc-support/python-interpreter-table/collect-data/aliases.nix
index 07ebf6782973..ea6df1b34571 100644
--- a/doc/doc-support/python-interpreter-table/collect-data/aliases.nix
+++ b/doc/doc-support/python-interpreter-table/collect-data/aliases.nix
@@ -1,6 +1,6 @@
 /* Look for aliases in the attrset `pkgs`.
 
-Two packages <pkgKey1> has and alias <pkgKey2> they return the same <table-fied-value> .
+Two packages <attrname1> has and alias <attrname2> they return the same <table-fied-value> .
 
 The return type is an attrset with the following shape:
 
diff --git a/doc/doc-support/python-interpreter-table/collect-data/default.nix b/doc/doc-support/python-interpreter-table/collect-data/default.nix
index d574d052316a..003d7c8f7082 100644
--- a/doc/doc-support/python-interpreter-table/collect-data/default.nix
+++ b/doc/doc-support/python-interpreter-table/collect-data/default.nix
@@ -10,7 +10,7 @@ let
   aliases =
     let
       # Collect interpreter keys to be excluded from the aliases set
-      excludeList = mapAttrsToList (_: value: value.pkgKey) interpreters;
+      excludeList = mapAttrsToList (_: value: value.attrname) interpreters;
     in
     import ./aliases.nix { inherit pkgs lib excludeList; };
 
@@ -18,7 +18,7 @@ let
   tableData = zipAttrsWith (_: values: values) [ aliases interpreters ];
 
   /* Return a list of table rows as attrsets.
-    The table columns are ${pkgKey}, ${aliases} and ${interpreterFieldValue}.
+    The table columns are ${attrname}, ${aliases} and ${interpreterFieldValue}.
   */
   toRows = data:
     # For each key in the sorted list merge their previously zipped values.
diff --git a/doc/doc-support/python-interpreter-table/collect-data/interpreters.nix b/doc/doc-support/python-interpreter-table/collect-data/interpreters.nix
index f42b2be95b00..eea0fa6ad840 100644
--- a/doc/doc-support/python-interpreter-table/collect-data/interpreters.nix
+++ b/doc/doc-support/python-interpreter-table/collect-data/interpreters.nix
@@ -5,7 +5,7 @@ The return type is an attrset with the following shape:
 {
   ${interpreterFieldValue} = {
     interpreter = ${interpreterFieldValue};
-    pkgKey = ${pkgKey};
+    attrname = ${attrname};
   };
   ....
 }
@@ -15,8 +15,8 @@ Example:
 
 ```
 {
-  "CPython 3.10" = { interpreter = "CPython 3.10"; pkgKey = "python310"; };
-  "PyPy 3.10" = { interpreter = "PyPy 3.10"; pkgKey = "pypy310"; };
+  "CPython 3.10" = { interpreter = "CPython 3.10"; attrname = "python310"; };
+  "PyPy 3.10" = { interpreter = "PyPy 3.10"; attrname = "pypy310"; };
   ....
 }
 ```
@@ -39,6 +39,6 @@ in mapAttrs'
       interpreterFieldValue
       {
         interpreter = interpreterFieldValue;
-        pkgKey = name;
+        attrname = name;
       })
     interpreters
diff --git a/doc/doc-support/python-interpreter-table/collect-data/nix/filters.nix b/doc/doc-support/python-interpreter-table/collect-data/nix/filters.nix
index 6695e7007e85..acdc17a543b9 100644
--- a/doc/doc-support/python-interpreter-table/collect-data/nix/filters.nix
+++ b/doc/doc-support/python-interpreter-table/collect-data/nix/filters.nix
@@ -1,17 +1,17 @@
-# `pkgKey` must follow the regex `r"(pypy|python)(\d*)"` (Python flavor)
+# `attrname` must follow the regex `r"(pypy|python)(\d*)"` (Python flavor)
 { lib }:
 let
-  aliasFilterWithExcludes = excludeList: pkgKey:
+  aliasFilterWithExcludes = excludeList: attrname:
     let
       inherit (lib.strings) removePrefix toIntBase10;
       # It's faster to prepend a 0 and call `toIntBase10` than to check if the suffix is ""
-      nameSuffix = "0" + (removePrefix "python" (removePrefix "pypy" pkgKey));
+      nameSuffix = "0" + (removePrefix "python" (removePrefix "pypy" attrname));
     in
-      ((lib.strings.hasPrefix "python" pkgKey) || (lib.strings.hasPrefix "pypy" pkgKey)) &&
+      ((lib.strings.hasPrefix "python" attrname) || (lib.strings.hasPrefix "pypy" attrname)) &&
       # If the suffix contains more than an int number, then it isn't an interpreter alias
       (builtins.tryEval(toIntBase10 nameSuffix)).success &&
       # Aliases are not part of the `pkgs.pythonInterpreters` attrs
-      ! builtins.elem pkgKey excludeList;
+      ! builtins.elem attrname excludeList;
 
 in {
   inherit aliasFilterWithExcludes;
