From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] workflows/labels: manage "needs: reviewer" label
Date: Thu, 03 Jul 2025 12:16:34 +0000
Message-ID: <422069.patch.7900a1618faf@nixpkgs.nixlore.dev>
In-Reply-To: <422069@nixpkgs.nixlore.dev>
References: <422069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422069/commits/7900a1618fafca40373dec053a0823988ed2d937
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This label allows finding pull requests which have no reviewer
requested, yet.
---
 .github/workflows/labels.yml | 31 +++++++++++++++++++++++++------
 1 file changed, 25 insertions(+), 6 deletions(-)

diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
index a226193233fb..c6ffd31ee1a2 100644
--- a/.github/workflows/labels.yml
+++ b/.github/workflows/labels.yml
@@ -133,11 +133,13 @@ jobs:
                 pull_number
               })).data
 
-              const approvals = new Set(
-                (await github.paginate(github.rest.pulls.listReviews, {
+              const reviews = await github.paginate(github.rest.pulls.listReviews, {
                   ...context.repo,
                   pull_number
-                }))
+                })
+
+              const approvals = new Set(
+                reviews
                 .filter(review => review.state == 'APPROVED')
                 .map(review => review.user?.id)
               )
@@ -169,13 +171,13 @@ jobs:
                   [ 'NONE', 'FIRST_TIMER', 'FIRST_TIME_CONTRIBUTOR' ].includes(pull_request.author_association),
               }
 
-              const run_id = (await github.rest.actions.listWorkflowRuns({
+              const { id: run_id, conclusion } = (await github.rest.actions.listWorkflowRuns({
                 ...context.repo,
                 workflow_id: 'pr.yml',
                 event: 'pull_request_target',
                 exclude_pull_requests: true,
                 head_sha: pull_request.head.sha
-              })).data.workflow_runs[0]?.id ??
+              })).data.workflow_runs[0] ??
                 // TODO: Remove this after 2025-09-17, at which point all eval.yml artifacts will have expired.
                 (await github.rest.actions.listWorkflowRuns({
                   ...context.repo,
@@ -185,13 +187,30 @@ jobs:
                   status: 'success',
                   exclude_pull_requests: true,
                   head_sha: pull_request.head.sha
-                })).data.workflow_runs[0]?.id
+                })).data.workflow_runs[0] ?? {}
 
               // Newer PRs might not have run Eval to completion, yet.
               // Older PRs might not have an eval.yml workflow, yet.
               // In either case we continue without fetching an artifact on a best-effort basis.
               log('Last eval run', run_id ?? '<n/a>')
 
+              if (conclusion === 'success') {
+                Object.assign(prLabels, {
+                  // We only set this label if the latest eval run was successful, because if it was not, it
+                  // *could* have requested reviewers. We will let the PR author fix CI first, before "escalating"
+                  // this PR to "needs: reviewer".
+                  // Since the first Eval run on a PR always sets rebuild labels, the same PR will be "recently
+                  // updated" for the next scheduled run. Thus, this label will still be set within a few minutes
+                  // after a PR is created, if required.
+                  // Note that a "requested reviewer" disappears once they have given a review, so we check
+                  // existing reviews, too.
+                  '9.needs: reviewer':
+                    !pull_request.draft &&
+                    pull_request.requested_reviewers.length == 0 &&
+                    reviews.length == 0,
+                })
+              }
+
               const artifact = run_id && (await github.rest.actions.listWorkflowRunArtifacts({
                 ...context.repo,
                 run_id,
