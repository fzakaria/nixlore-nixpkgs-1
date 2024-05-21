From: "Valentin Gagarin" <valentin.gagarin@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/18] pass lib as well
Date: Tue, 21 May 2024 14:08:06 +0000
Message-ID: <313408.patch.fc7858f728eb@nixpkgs.nixlore.dev>
In-Reply-To: <313408@nixpkgs.nixlore.dev>
References: <313408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313408/commits/fc7858f728ebd8c2bb2fef7a24dce1e1c2a063ef
X-GitHub-Login: alejandrosame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../collect-data/default.nix                  | 31 ++++++++++++-------
 .../python-interpreter-table/default.nix      |  4 +--
 2 files changed, 21 insertions(+), 14 deletions(-)

diff --git a/doc/doc-support/python-interpreter-table/collect-data/default.nix b/doc/doc-support/python-interpreter-table/collect-data/default.nix
index b76ad52ed13e..622354351311 100644
--- a/doc/doc-support/python-interpreter-table/collect-data/default.nix
+++ b/doc/doc-support/python-interpreter-table/collect-data/default.nix
@@ -1,26 +1,33 @@
-{ pkgs }:
+{ pkgs, lib }:
 let
-  inherit (pkgs.lib.attrsets) attrNames mapAttrsToList mergeAttrsList zipAttrsWith;
-  inherit (pkgs.lib.lists) sortOn map;
+  inherit (lib.attrsets) attrNames mapAttrsToList mergeAttrsList zipAttrsWith;
+  inherit (lib.lists) sortOn map;
 
-  interpreters = import ./interpreters.nix { inherit (pkgs) lib pythonInterpreters; };
-  aliases = let
+  interpreters = import ./interpreters.nix {
+    inherit lib;
+    inherit (pkgs) pythonInterpreters;
+  };
+  aliases =
+    let
       # Collect interpreter keys to be excluded from the aliases set
       excludeList = mapAttrsToList (_: value: value.pkgKey) interpreters;
-    in import ./aliases.nix { inherit (pkgs) lib; inherit pkgs excludeList; };
+    in
+    import ./aliases.nix { inherit pkgs lib excludeList; };
 
   #  Combine results from interpreters and aliases zipped by ${interpreterFieldValue}.
-  tableData = zipAttrsWith (_: values: values) [aliases interpreters];
+  tableData = zipAttrsWith (_: values: values) [ aliases interpreters ];
 
   /* Return a list of table rows as attrsets.
     The table columns are ${pkgKey}, ${aliases} and ${interpreterFieldValue}.
   */
-  toRows = data: let
-      toComparable = import ./nix/toComparable.nix { inherit (pkgs) lib; };
+  toRows = data:
+    let
+      toComparable = import ./nix/toComparable.nix { inherit lib; };
       # Get a sorted list with the table data keys.
       tableEntryKeyList = sortOn toComparable (attrNames data);
     in
-      # For each key in the sorted list merge their previously zipped values.
-      map (key: mergeAttrsList data.${key}) tableEntryKeyList;
+    # For each key in the sorted list merge their previously zipped values.
+    map (key: mergeAttrsList data.${key}) tableEntryKeyList;
 
-in toRows tableData
+in
+toRows tableData
diff --git a/doc/doc-support/python-interpreter-table/default.nix b/doc/doc-support/python-interpreter-table/default.nix
index 3e569f9955a9..ef0323f448b6 100644
--- a/doc/doc-support/python-interpreter-table/default.nix
+++ b/doc/doc-support/python-interpreter-table/default.nix
@@ -11,7 +11,7 @@ let
   in concatStringsSep ":" (map (x: "${(getBin x).outPath}/bin") inputs);
 
   data = pkgs.writeText "python-interpreter-table.md"
-    (toJSON (import ./collect-data { inherit pkgs; }));
+    (toJSON (import ./collect-data { inherit pkgs; inherit (pkgs) lib; }));
 
   headers = ''["Package","Aliases", "Interpreter"]'';
   keys = ''[.pkgKey, (if .aliases == null then "" else .aliases|join(", ") end) , .interpreter]'';
@@ -22,4 +22,4 @@ in pkgs.runCommand "python-table-md" { inherit paths data; } ''
     | jq -r '(${headers} | (., map(length*"-"))), (.[] | ${keys}) | @tsv' -- \
     | column -t -s$'\t' -o ' | ' \
     | awk '{print "| "$0" |"}' > $out
-''
\ No newline at end of file
+''
