From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/eval: output per chunk stats
Date: Fri, 18 Apr 2025 11:44:27 +0000
Message-ID: <399720.patch.fa69ce05d646@nixpkgs.nixlore.dev>
In-Reply-To: <399720@nixpkgs.nixlore.dev>
References: <399720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399720/commits/fa69ce05d6461998bf9b8ea6095e3abe9140403a
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/eval/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/ci/eval/default.nix b/ci/eval/default.nix
index 6115feddfba8..8537084b1bd5 100644
--- a/ci/eval/default.nix
+++ b/ci/eval/default.nix
@@ -179,6 +179,8 @@ let
           xargs -I{} -P"$cores" \
           ${singleChunk} "$chunkSize" {} "$evalSystem" "$chunkOutputDir"
 
+        cp -r "$chunkOutputDir"/stats $out/stats-by-chunk
+
         if (( chunkSize * chunkCount != attrCount )); then
           # A final incomplete chunk would mess up the stats, don't include it
           rm "$chunkOutputDir"/stats/"$seq_end"
@@ -253,6 +255,12 @@ let
           done
         } |
           jq -s from_entries > $out/stats.json
+
+        mkdir -p $out/stats
+
+        for d in ${resultsDir}/*; do
+          cp -r "$d"/stats-by-chunk $out/stats/$(basename "$d")
+        done
       '';
 
   compare = import ./compare {
