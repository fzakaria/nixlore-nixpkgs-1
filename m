From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ci/get-merge-commit.sh: Exit for non-open PRs
Date: Thu, 10 Oct 2024 19:15:43 +0000
Message-ID: <347786.patch.048f4aa537ec@nixpkgs.nixlore.dev>
In-Reply-To: <347786@nixpkgs.nixlore.dev>
References: <347786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347786/commits/048f4aa537ec81b23454d61f559e31477e4f7af2
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If PRs aren't open (either merged or closed), GitHub never computes
whether the PR is mergeable, so we'd wait forever, which has been
happening:
https://github.com/NixOS/nixpkgs/actions/runs/11279197077/job/31369348101#step:2:59
---
 ci/get-merge-commit.sh | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/ci/get-merge-commit.sh b/ci/get-merge-commit.sh
index 8d4877ecc4c3..75fc7fcbe60f 100755
--- a/ci/get-merge-commit.sh
+++ b/ci/get-merge-commit.sh
@@ -26,6 +26,14 @@ while true; do
         -H "Accept: application/vnd.github+json" \
         -H "X-GitHub-Api-Version: 2022-11-28" \
         "/repos/$repo/pulls/$prNumber")
+
+    # Non-open PRs won't have their mergeability computed no matter what
+    state=$(jq -r .state <<< "$prInfo")
+    if [[ "$state" != open ]]; then
+        log "PR is not open anymore"
+        exit 2
+    fi
+
     mergeable=$(jq -r .mergeable <<< "$prInfo")
     if [[ "$mergeable" == "null" ]]; then
         if (( retryCount == 0 )); then
