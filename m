From: "Noa Aarts" <noa@voorwaarts.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] add changed packages to build summary
Date: Sat, 30 Nov 2024 08:02:29 +0000
Message-ID: <360333.patch.555d26b10ec6@nixpkgs.nixlore.dev>
In-Reply-To: <360333@nixpkgs.nixlore.dev>
References: <360333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360333/commits/555d26b10ec6c5caee1f7da1826b0a6bb3c5293a
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/eval.yml | 2 +-
 ci/eval/default.nix        | 6 ++++++
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
index 90be4670e414..a4435345f4cd 100644
--- a/.github/workflows/eval.yml
+++ b/.github/workflows/eval.yml
@@ -210,7 +210,7 @@ jobs:
             --arg beforeResultDir ./baseResult \
             --arg afterResultDir ./prResult \
             -o comparison
-
+          cat comparison/step-summary.md >> "$GITHUB_STEP_SUMMARY"
           # TODO: Request reviews from maintainers for packages whose files are modified in the PR
 
       - name: Upload the combined results
diff --git a/ci/eval/default.nix b/ci/eval/default.nix
index efd8d6637a2d..42a4d3729741 100644
--- a/ci/eval/default.nix
+++ b/ci/eval/default.nix
@@ -261,6 +261,12 @@ let
           --slurpfile after ${afterResultDir}/outpaths.json \
           > $out/changed-paths.json
 
+        echo "## Added\n" > $out/step-summary.md
+        jq -r '.attrdiff.added[]' $out/changed-paths.json >> $out/step-summary.md
+        echo "\n## Removed\n" >> $out/step-summary.md
+        jq -r '.attrdiff.removed[]' $out/changed-paths.json >> $out/step-summary.md
+        echo "\n## Changed\n" >> $out/step-summary.md
+        jq -r '.attrdiff.changed[]' $out/changed-paths.json >> $out/step-summary.md
         # TODO: Compare eval stats
       '';
 
