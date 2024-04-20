From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] check-cherry-picks.sh: "pass" commit differences but post check-run with warning
Date: Sat, 20 Apr 2024 21:15:29 +0000
Message-ID: <305628.patch.0b64cf31d66c@nixpkgs.nixlore.dev>
In-Reply-To: <305628@nixpkgs.nixlore.dev>
References: <305628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305628/commits/0b64cf31d66cb6a8a9a36c2f48d5df25979a1ba7
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"failing" when commit differences are found is confusing, but
"neutral" outcomes are only supported by the check-runs API. so
in cases where we just have warnings, post a neutral check-run
conclusion.

check-runs have a markdown-based summary page they can use to
show results - while it would be nice to use this to show the
diff-diff, it doesn't allow the custom colouring that the git
output uses to make it more digestible. so that page is just
used to list the problem commits and link to the action run
from where the annotation links can be followed to see the
(coloured) terminal output.
---
 .github/workflows/check-cherry-picks.yml  |  6 +-
 maintainers/scripts/check-cherry-picks.sh | 77 ++++++++++++++++++++---
 2 files changed, 75 insertions(+), 8 deletions(-)

diff --git a/.github/workflows/check-cherry-picks.yml b/.github/workflows/check-cherry-picks.yml
index 8dfc3f6c0606..7682fc927f10 100644
--- a/.github/workflows/check-cherry-picks.yml
+++ b/.github/workflows/check-cherry-picks.yml
@@ -5,7 +5,8 @@ on:
      - 'release-**'
      - 'staging-**'
 
-permissions: {}
+permissions:
+  checks: write
 
 jobs:
   check:
@@ -20,5 +21,8 @@ jobs:
       env:
         BASE_SHA: ${{ github.event.pull_request.base.sha }}
         HEAD_SHA: ${{ github.event.pull_request.head.sha }}
+        GITHUB_TOKEN: ${{ secrets.GITHUB_TOKEN }}
+        REPO_API_URL: https://api.github.com/repos/${{ github.repository }}
+        SELF_RUN_URL: https://github.com/${{ github.repository }}/actions/runs/${{ github.run_id }}
       run: |
         ./maintainers/scripts/check-cherry-picks.sh "$BASE_SHA" "$HEAD_SHA"
diff --git a/maintainers/scripts/check-cherry-picks.sh b/maintainers/scripts/check-cherry-picks.sh
index e7ffe2bf4c73..87788fcacf86 100755
--- a/maintainers/scripts/check-cherry-picks.sh
+++ b/maintainers/scripts/check-cherry-picks.sh
@@ -4,12 +4,38 @@
 set -e
 
 if [ $# != "2" ] ; then
-  echo "usage: check-cherry-picks.sh base_rev head_rev"
+  echo "usage: check-cherry-picks.sh base_rev head_rev" >&2
   exit 2
 fi
 
 PICKABLE_BRANCHES=${PICKABLE_BRANCHES:-master staging release-??.?? staging-??.??}
-problem=0
+has_error=0
+has_warning=0
+
+if [ "$GITHUB_ACTIONS" = 'true' ] ; then
+  if ! type -p jq > /dev/null ; then
+    echo "check-cherry-picks.sh expects 'jq' to be present in GITHUB_ACTIONS mode" >&2
+    exit 2
+  fi
+  if ! type -p curl > /dev/null ; then
+    echo "check-cherry-picks.sh expects 'curl' to be present in GITHUB_ACTIONS mode" >&2
+    exit 2
+  fi
+  if [ -z "$REPO_API_URL" ] ; then
+    echo 'check-cherry-picks.sh expects $REPO_API_URL to be set in GITHUB_ACTIONS mode' >&2
+    exit 2
+  fi
+  if [ -z "$SELF_RUN_URL" ] ; then
+    echo 'check-cherry-picks.sh expects $SELF_RUN_URL to be set in GITHUB_ACTIONS mode' >&2
+    exit 2
+  fi
+  if [ -z "$GITHUB_TOKEN" ] ; then
+    echo 'check-cherry-picks.sh expects $GITHUB_TOKEN to be set in GITHUB_ACTIONS mode' >&2
+    exit 2
+  fi
+
+  WARNINGS_MD=$(mktemp)
+fi
 
 while read new_commit_sha ; do
   if [ -z "$new_commit_sha" ] ; then
@@ -60,9 +86,16 @@ while read new_commit_sha ; do
 
           $range_diff_common --color
 
-          echo "Note this should not necessarily be treated as a hard fail, but a reviewer's attention should" \
-            "be drawn to it and github actions have no way of doing that but to raise a 'failure'"
-          problem=1
+          if [ "$GITHUB_ACTIONS" = 'true' ] ; then
+            cat >> "$WARNINGS_MD" <<EOF
+
+> [!WARNING]
+> Difference between $new_commit_sha and original $original_commit_sha may warrant inspection
+
+EOF
+          fi
+
+          has_warning=1
         else
           echo "  ✔ $original_commit_sha highly similar to $new_commit_sha"
           $range_diff_common --color
@@ -87,11 +120,41 @@ while read new_commit_sha ; do
   fi
   echo "$original_commit_sha not found in any pickable branch"
 
-  problem=1
+  has_error=1
 done <<< "$(
   git rev-list \
     -E -i --grep="cherry.*[0-9a-f]{40}" --reverse \
     "$1..$2"
 )"
 
-exit $problem
+if [ "$has_error" != '0' ] ; then
+  exit $has_error
+fi
+
+if [ "$GITHUB_ACTIONS" = 'true' ] && [ "$has_warning" != '0' ] ; then
+  echo ::group::Setting github check-run for warnings
+  cat >> "$WARNINGS_MD" <<EOF
+
+[See diffs]($SELF_RUN_URL)
+
+EOF
+
+  HEAD_SHA="$2" curl -L \
+    -X POST \
+    -H "Accept: application/vnd.github+json" \
+    -H "Authorization: Bearer $GITHUB_TOKEN" \
+    -H "X-GitHub-Api-Version: 2022-11-28" \
+    "$REPO_API_URL/check-runs" \
+    -d "$(jq --raw-input --slurp '{
+      name: "cherry-picks-warrant-inspection",
+      status: "completed",
+      conclusion: "neutral",
+      details_url: env.SELF_RUN_URL,
+      head_sha: env.HEAD_SHA,
+      output: {
+        title: "Cherry-picks may warrant inspection",
+        summary: .,
+      },
+    }' < "$WARNINGS_MD")"
+  echo ::endgroup::
+fi
