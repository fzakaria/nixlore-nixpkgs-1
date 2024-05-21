From: "Valentin Gagarin" <valentin.gagarin@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/18] concatenate strings in Nix
Date: Tue, 21 May 2024 14:08:18 +0000
Message-ID: <313408.patch.3b7f44485209@nixpkgs.nixlore.dev>
In-Reply-To: <313408@nixpkgs.nixlore.dev>
References: <313408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313408/commits/3b7f44485209ba44cb6b9206a6c3cc0add822c26
X-GitHub-Login: alejandrosame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-interpreter-table/collect-data/default.nix    | 9 ++++++++-
 doc/doc-support/python-interpreter-table/default.nix     | 3 +--
 2 files changed, 9 insertions(+), 3 deletions(-)

diff --git a/doc/doc-support/python-interpreter-table/collect-data/default.nix b/doc/doc-support/python-interpreter-table/collect-data/default.nix
index 6df6c9f53894..b93ecdf67360 100644
--- a/doc/doc-support/python-interpreter-table/collect-data/default.nix
+++ b/doc/doc-support/python-interpreter-table/collect-data/default.nix
@@ -120,7 +120,14 @@ let
   ]
   */
   toRows = data:
-    map (interpreter: data.${interpreter} // { inherit interpreter; }) (naturalSort (attrNames data));
+    map (interpreter:
+      {
+        aliases = join ", " data.${interpreter}.aliases or [];
+        inherit (data.${interpreter}) attrname;
+        inherit interpreter;
+      }
+    ) (naturalSort (attrNames data));
 
+  join = lib.strings.concatStringsSep;
 in
 toRows result
diff --git a/doc/doc-support/python-interpreter-table/default.nix b/doc/doc-support/python-interpreter-table/default.nix
index 2e22e28a23ad..b0312fef0389 100644
--- a/doc/doc-support/python-interpreter-table/default.nix
+++ b/doc/doc-support/python-interpreter-table/default.nix
@@ -9,7 +9,6 @@ let
   data = pkgs.writeText "python-interpreter-table.md"
     (toJSON (import ./collect-data { inherit pkgs; inherit (pkgs) lib; }));
 
-  keys = ''[.attrname, (if .aliases == null then "" else .aliases|join(", ") end) , .interpreter]'';
 in pkgs.runCommand "python-table-md" {
     EXTRA_PATH = with pkgs; lib.makeBinPath [ jq unixtools.column ];
     inherit data;
@@ -20,7 +19,7 @@ in pkgs.runCommand "python-table-md" {
   |-|-|-|
   EOF
   cat $data \
-    | jq --raw-output '(.[] | ${keys}) | @tsv' -- \
+    | jq --raw-output '(.[] | [.attrname, .aliases, .interpreter]) | @tsv' -- \
     | column -t -s$'\t' -o ' | ' \
     | awk '{print "| "$0" |"}' >> $out
   ''
