From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] workflows/get-merge-commit: only grab merge commit once
Date: Tue, 13 May 2025 19:10:50 +0000
Message-ID: <406825.patch.be3b40fe0c2d@nixpkgs.nixlore.dev>
In-Reply-To: <406825@nixpkgs.nixlore.dev>
References: <406825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406825/commits/be3b40fe0c2d5d1bb69b4bf3611967394e197f6d
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, the `get-merge-commit` job is inherently racey, as we can't
control whether these jobs will run at the same time, so it's possible
that the merge/target commits will change if the target gets updated
in between `get-merge-commit` runs.

This is bad enough in theory (and maybe has even caused some oddities in
the CI setup in the past), but it essentially makes the release checks
untentable on days where lots of people are merging things.

So, this change fixes it by electing the eval workflow as the "leader,"
and having all other jobs wait for it to determine which commits will be
checked.
---
 .github/workflows/eval.yml             |  2 +
 .github/workflows/get-merge-commit.yml | 63 ++++++++++++++++++++++++--
 2 files changed, 62 insertions(+), 3 deletions(-)

diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
index ce9378e62320..fcdfdc7d60cf 100644
--- a/.github/workflows/eval.yml
+++ b/.github/workflows/eval.yml
@@ -21,6 +21,8 @@ permissions: {}
 jobs:
   get-merge-commit:
     uses: ./.github/workflows/get-merge-commit.yml
+    with:
+      leader: true
 
   outpaths:
     name: Outpaths
diff --git a/.github/workflows/get-merge-commit.yml b/.github/workflows/get-merge-commit.yml
index edbda3e040eb..18ffa2b251f8 100644
--- a/.github/workflows/get-merge-commit.yml
+++ b/.github/workflows/get-merge-commit.yml
@@ -5,6 +5,14 @@ on:
     paths:
       - .github/workflows/get-merge-commit.yml
   workflow_call:
+    inputs:
+      leader:
+        description: "Whether this job should get the merge commit, or wait for another job to do so"
+        type: boolean
+      leaderName:
+        description: "The name of the leader workflow"
+        type: string
+        default: "eval.yml"
     outputs:
       mergedSha:
         description: "The merge commit SHA"
@@ -22,8 +30,8 @@ jobs:
   resolve-merge-commit:
     runs-on: ubuntu-24.04-arm
     outputs:
-      mergedSha: ${{ steps.merged.outputs.mergedSha }}
-      targetSha: ${{ steps.merged.outputs.targetSha }}
+      mergedSha: ${{ steps.getCommits.outputs.mergedSha }}
+      targetSha: ${{ steps.getCommits.outputs.targetSha }}
       systems: ${{ steps.systems.outputs.systems }}
     steps:
       - uses: actions/checkout@11bd71901bbe5b1630ceea73d27597364c9af683 # v4.2.2
@@ -32,6 +40,7 @@ jobs:
           sparse-checkout: ci
 
       - name: Check if the PR can be merged and get the test merge commit
+        if: inputs.leader == true
         id: merged
         env:
           GH_TOKEN: ${{ github.token }}
@@ -44,7 +53,7 @@ jobs:
             pull_request*)
               if commits=$(base/ci/get-merge-commit.sh ${{ github.repository }} ${{ github.event.number }}); then
                 echo -e "Checking the commits:\n$commits"
-                echo "$commits" >> "$GITHUB_OUTPUT"
+                echo "$commits" >> checked-commits
               else
                 # Skipping so that no notifications are sent
                 echo "Skipping the rest..."
@@ -52,6 +61,54 @@ jobs:
               ;;
           esac
 
+      - name: Upload commits to check as an artifact
+        if: inputs.leader == true
+        uses: actions/upload-artifact@ea165f8d65b6e75b540449e92b4886f43607fa02 # v4.6.2
+        with:
+          name: checked-commits
+          path: checked-commits
+
+      - name: Get leader workflow's run ID
+        id: getLeaderRun
+        timeout-minutes: 5
+        if: inputs.leader == false
+        env:
+          LEADER: ${{ inputs.leaderName }}
+          GH_TOKEN: ${{ github.token }}
+          REPOSITORY: ${{ github.repository }}
+          HEAD_SHA: ${{ github.event.pull_request.head.sha }}
+        run: |
+          if ! run=$(gh api --method GET /repos/"$REPOSITORY"/actions/workflows/"$LEADER"/runs \
+            -f head_sha="$HEAD_SHA" \
+            --jq '.workflow_runs | sort_by(.run_started_at) | .[-1]') \
+            || [[ -z "$run" ]]; then
+            echo "Could not find a leader ($LEADER) workflow run for $HEAD_SHA"
+            exit 1
+          fi
+          echo "Leader is $(jq .html_url <<< "$run")"
+          runId=$(jq .id <<< "$run")
+          artifactCount=$(gh api --method GET /repos/"$REPOSITORY"/actions/runs/"$runId"/artifacts --jq '.total_count')
+          while (( artifactCount < 1 )); do
+            echo "Leader workflow didn't get merge commit yet, waiting 10 seconds before checking again"
+            sleep 10
+            artifactCount=$(gh api --method GET /repos/"$REPOSITORY"/actions/runs/"$runId"/artifacts --jq '.total_count')
+          done
+
+          echo "leaderRunId=$runId" >> "$GITHUB_OUTPUT"
+
+      - name: Download commit hashes from leader
+        if: inputs.leader == false
+        uses: actions/download-artifact@v4
+        with:
+          name: checked-commits
+          github-token: ${{ github.token }}
+          run-id: ${{ steps.getLeaderRun.outputs.leaderRunId }}
+
+      - name: Output commits
+        id: getCommits
+        run: |
+          cat checked-commits >> "$GITHUB_OUTPUT"
+
       - name: Load supported systems
         id: systems
         run: |
