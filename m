From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] ci/eval.combine: avoid parsing of plain text file into JSON
Date: Sat, 24 May 2025 10:53:48 +0000
Message-ID: <410480.patch.6f6eec223e44@nixpkgs.nixlore.dev>
In-Reply-To: <410480@nixpkgs.nixlore.dev>
References: <410480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410480/commits/6f6eec223e44211bb0101a6cc325431dce9e30bb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of parsing a plain text file with jq, we can make nix-env output
JSON directly, which is significantly faster.

This saves about 8 out of 10 seconds for the combine step.

(cherry picked from commit 138393e0bab1c6cd9a78aeba8dd196065cf1eefd)
(cherry picked from commit 3302c73cb738f401c4557467c923550d19a6c759)
---
 ci/eval/default.nix | 22 ++++------------------
 1 file changed, 4 insertions(+), 18 deletions(-)

diff --git a/ci/eval/default.nix b/ci/eval/default.nix
index cb6bef8d0dca..2e5ac008312f 100644
--- a/ci/eval/default.nix
+++ b/ci/eval/default.nix
@@ -96,7 +96,7 @@ let
           --option restrict-eval true \
           --option allow-import-from-derivation false \
           --query --available \
-          --no-name --attr-path --out-path \
+          --out-path --json \
           --show-trace \
           --arg chunkSize "$chunkSize" \
           --arg myChunk "$myChunk" \
@@ -188,7 +188,7 @@ let
           rm "$chunkOutputDir"/stats/"$seq_end"
         fi
 
-        cat "$chunkOutputDir"/result/* > $out/${evalSystem}/paths
+        cat "$chunkOutputDir"/result/* | jq -s 'add | map_values(.outputs)' > $out/${evalSystem}/paths.json
       '';
 
   combine =
@@ -204,22 +204,8 @@ let
       ''
         mkdir -p $out
 
-        # Transform output paths to JSON
-        cat ${resultsDir}/*/paths |
-          jq --sort-keys --raw-input --slurp '
-            split("\n") |
-            map(select(. != "") | split(" ") | map(select(. != ""))) |
-            map(
-              {
-                key: .[0],
-                value: .[1] | split(";") | map(split("=") |
-                  if length == 1 then
-                    { key: "out", value: .[0] }
-                  else
-                    { key: .[0], value: .[1] }
-                  end) | from_entries}
-            ) | from_entries
-          ' > $out/outpaths.json
+        # Combine output paths from all systems
+        cat ${resultsDir}/*/paths.json | jq -s add > $out/outpaths.json
 
         mkdir -p $out/stats
 
