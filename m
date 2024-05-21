From: "Valentin Gagarin" <valentin.gagarin@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/18] use naturalSort
Date: Tue, 21 May 2024 14:08:09 +0000
Message-ID: <313408.patch.cb7a8b25e96d@nixpkgs.nixlore.dev>
In-Reply-To: <313408@nixpkgs.nixlore.dev>
References: <313408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313408/commits/cb7a8b25e96d60ed674600e46cf74346dec2134a
X-GitHub-Login: alejandrosame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../collect-data/default.nix                  |  9 ++----
 .../collect-data/nix/toComparable.nix         | 32 -------------------
 2 files changed, 2 insertions(+), 39 deletions(-)
 delete mode 100644 doc/doc-support/python-interpreter-table/collect-data/nix/toComparable.nix

diff --git a/doc/doc-support/python-interpreter-table/collect-data/default.nix b/doc/doc-support/python-interpreter-table/collect-data/default.nix
index 622354351311..d574d052316a 100644
--- a/doc/doc-support/python-interpreter-table/collect-data/default.nix
+++ b/doc/doc-support/python-interpreter-table/collect-data/default.nix
@@ -1,7 +1,7 @@
 { pkgs, lib }:
 let
   inherit (lib.attrsets) attrNames mapAttrsToList mergeAttrsList zipAttrsWith;
-  inherit (lib.lists) sortOn map;
+  inherit (lib.lists) sortOn map naturalSort;
 
   interpreters = import ./interpreters.nix {
     inherit lib;
@@ -21,13 +21,8 @@ let
     The table columns are ${pkgKey}, ${aliases} and ${interpreterFieldValue}.
   */
   toRows = data:
-    let
-      toComparable = import ./nix/toComparable.nix { inherit lib; };
-      # Get a sorted list with the table data keys.
-      tableEntryKeyList = sortOn toComparable (attrNames data);
-    in
     # For each key in the sorted list merge their previously zipped values.
-    map (key: mergeAttrsList data.${key}) tableEntryKeyList;
+    map (key: mergeAttrsList data.${key}) (naturalSort (attrNames data));
 
 in
 toRows tableData
diff --git a/doc/doc-support/python-interpreter-table/collect-data/nix/toComparable.nix b/doc/doc-support/python-interpreter-table/collect-data/nix/toComparable.nix
deleted file mode 100644
index d98cc9858496..000000000000
--- a/doc/doc-support/python-interpreter-table/collect-data/nix/toComparable.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-/* Convert a "<name> <version>" string to a comparable list.
-
-The purpose of this function is to allow for
-natural sorting of strings representing versioned names,
-where the version are numbers separated by dots.
-
-Examples:
-
-- `toComparable "CPython"` returns `[ "CPython" 0 ]`
-- `toComparable "CPython 3"` returns `[ "CPython" 3 ]`
-- `toComparable "CPython 3.0"` returns `[ "CPython" 3 0 ]`
-- `toComparable "CPython 3.9"` returns `[ "CPython" 3 9 ]`
-- `toComparable "CPython 3.10"` returns `[ "CPython" 3 10 ]`
-*/
-{ lib }:
-str:
-let
-  inherit (lib.lists) head length map tail;
-  inherit (lib.strings) splitString toInt;
-  inherit (lib.versions) splitVersion;
-
-  versionToIntList = versionSuffix:
-    (stringListToIntList (splitVersion (head (tail versionSuffix))));
-
-  stringListToIntList = map (x: toInt x);
-
-  # The head corresponds with the name and
-  # the tail corresponds with the version.
-  lst = splitString " " str;
-in
-  if length lst == 1 then lst ++ [0]
-  else [(head lst)] ++ versionToIntList lst
