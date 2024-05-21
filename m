From: "Valentin Gagarin" <valentin.gagarin@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/18] use makeBinPath
Date: Tue, 21 May 2024 14:08:07 +0000
Message-ID: <313408.patch.bcc750e3463e@nixpkgs.nixlore.dev>
In-Reply-To: <313408@nixpkgs.nixlore.dev>
References: <313408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313408/commits/bcc750e3463e3d8073d42d50f384a42bba126059
X-GitHub-Login: alejandrosame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/doc-support/python-interpreter-table/default.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/doc/doc-support/python-interpreter-table/default.nix b/doc/doc-support/python-interpreter-table/default.nix
index ef0323f448b6..14e40a01f2c0 100644
--- a/doc/doc-support/python-interpreter-table/default.nix
+++ b/doc/doc-support/python-interpreter-table/default.nix
@@ -6,18 +6,14 @@ let
   inherit (pkgs.lib.lists) map;
   inherit (pkgs.lib.strings) concatStringsSep toJSON;
 
-  paths = let
-    inputs = [ pkgs.jq pkgs.unixtools.column ];
-  in concatStringsSep ":" (map (x: "${(getBin x).outPath}/bin") inputs);
-
   data = pkgs.writeText "python-interpreter-table.md"
     (toJSON (import ./collect-data { inherit pkgs; inherit (pkgs) lib; }));
 
   headers = ''["Package","Aliases", "Interpreter"]'';
   keys = ''[.pkgKey, (if .aliases == null then "" else .aliases|join(", ") end) , .interpreter]'';
 
-in pkgs.runCommand "python-table-md" { inherit paths data; } ''
-  export PATH=$PATH:$paths
+in pkgs.runCommand "python-table-md" { inherit data; } ''
+  export PATH=$PATH:${with pkgs; lib.makeBinPath [ jq unixtools.column ]}
   cat $data \
     | jq -r '(${headers} | (., map(length*"-"))), (.[] | ${keys}) | @tsv' -- \
     | column -t -s$'\t' -o ' | ' \
