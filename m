From: "Valentin Gagarin" <valentin.gagarin@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/18] don't generate static data
Date: Tue, 21 May 2024 14:08:08 +0000
Message-ID: <313408.patch.686b472d037f@nixpkgs.nixlore.dev>
In-Reply-To: <313408@nixpkgs.nixlore.dev>
References: <313408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313408/commits/686b472d037ffe044b72ecbe68cfa2a53a6fca8e
X-GitHub-Login: alejandrosame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-interpreter-table/default.nix      | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/doc/doc-support/python-interpreter-table/default.nix b/doc/doc-support/python-interpreter-table/default.nix
index 14e40a01f2c0..83fd84653e62 100644
--- a/doc/doc-support/python-interpreter-table/default.nix
+++ b/doc/doc-support/python-interpreter-table/default.nix
@@ -9,13 +9,18 @@ let
   data = pkgs.writeText "python-interpreter-table.md"
     (toJSON (import ./collect-data { inherit pkgs; inherit (pkgs) lib; }));
 
-  headers = ''["Package","Aliases", "Interpreter"]'';
   keys = ''[.pkgKey, (if .aliases == null then "" else .aliases|join(", ") end) , .interpreter]'';
-
-in pkgs.runCommand "python-table-md" { inherit data; } ''
-  export PATH=$PATH:${with pkgs; lib.makeBinPath [ jq unixtools.column ]}
+in pkgs.runCommand "python-table-md" {
+    EXTRA_PATH = with pkgs; lib.makeBinPath [ jq unixtools.column ];
+    inherit data;
+  } ''
+  export PATH=$PATH:$EXTRA_PATH
+  cat > $out << EOF
+  | Package | Aliases | Interpeter |
+  |-|-|-|
+  EOF
   cat $data \
-    | jq -r '(${headers} | (., map(length*"-"))), (.[] | ${keys}) | @tsv' -- \
+    | jq --raw-output '(.[] | ${keys}) | @tsv' -- \
     | column -t -s$'\t' -o ' | ' \
-    | awk '{print "| "$0" |"}' > $out
-''
+    | awk '{print "| "$0" |"}' >> $out
+  ''
