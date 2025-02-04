From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] workflows/eval: rename BASE_SHA to TARGET_SHA
Date: Tue, 04 Feb 2025 09:37:29 +0000
Message-ID: <379302.patch.5ec6b119e33c@nixpkgs.nixlore.dev>
In-Reply-To: <379302@nixpkgs.nixlore.dev>
References: <379302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379302/commits/5ec6b119e33c661ba731ea39d40f72758ae6d6de
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be in line with the terminology introduced in the README.md in the
same folder.

(cherry picked from commit 93df51fa3360017b2e92e6a65246519551cd0c7b)
---
 .github/workflows/eval.yml | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
index 4c545f8c0815..abf9b7c33704 100644
--- a/.github/workflows/eval.yml
+++ b/.github/workflows/eval.yml
@@ -171,10 +171,10 @@ jobs:
         run: |
           # Get the latest eval.yml workflow run for the PR's target commit
           if ! run=$(gh api --method GET /repos/"$REPOSITORY"/actions/workflows/eval.yml/runs \
-            -f head_sha="$BASE_SHA" -f event=push \
+            -f head_sha="$TARGET_SHA" -f event=push \
             --jq '.workflow_runs | sort_by(.run_started_at) | .[-1]') \
             || [[ -z "$run" ]]; then
-            echo "Could not find an eval.yml workflow run for $BASE_SHA, cannot make comparison"
+            echo "Could not find an eval.yml workflow run for $TARGET_SHA, cannot make comparison"
             exit 1
           fi
           echo "Comparing against $(jq .html_url <<< "$run")"
@@ -195,7 +195,7 @@ jobs:
           echo "targetRunId=$runId" >> "$GITHUB_OUTPUT"
         env:
           REPOSITORY: ${{ github.repository }}
-          BASE_SHA: ${{ needs.attrs.outputs.targetSha }}
+          TARGET_SHA: ${{ needs.attrs.outputs.targetSha }}
           GH_TOKEN: ${{ github.token }}
 
       - uses: actions/download-artifact@v4
