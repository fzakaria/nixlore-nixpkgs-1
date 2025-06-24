From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] workflows/labels: save an API request when running in pull_request context
Date: Tue, 24 Jun 2025 13:40:33 +0000
Message-ID: <419565.patch.db74fdb4d7da@nixpkgs.nixlore.dev>
In-Reply-To: <419565@nixpkgs.nixlore.dev>
References: <419565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419565/commits/db74fdb4d7da8e9eced09ca25728dd91d0878699
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We previously ran another list request in this case, but don't need to
anymore - we already have the `pull_request` context available.

(cherry picked from commit 8b5101554abc12b9fdf6be4095f11b1d0b1e2892)
---
 .github/workflows/labels.yml | 94 ++++++++++++++++--------------------
 1 file changed, 41 insertions(+), 53 deletions(-)

diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
index 0cace4e0217b..7bf96fe5856d 100644
--- a/.github/workflows/labels.yml
+++ b/.github/workflows/labels.yml
@@ -131,16 +131,6 @@ jobs:
             if (process.env.UPDATED_WITHIN && !/^\d+$/.test(process.env.UPDATED_WITHIN))
               throw new Error('Please enter "updated within" as integer in hours.')
 
-            // To simplify this action's logic we fetch the pull_request data again below, even if
-            // we are already in a pull_request event's context and would have the data readily
-            // available. We do this by filtering the list of pull requests with head and base
-            // branch - there can only be a single open Pull Request for any such combination.
-            const prEventCondition = !context.payload.pull_request ? undefined : {
-              // "label" is in the format of `user:branch` or `org:branch`
-              head: context.payload.pull_request.head.label,
-              base: context.payload.pull_request.base.ref
-            }
-
             async function handle(pull_request, done, cutoff) {
               try {
                 const log = (k,v,skip) => {
@@ -157,8 +147,7 @@ jobs:
                   ...context.repo,
                   workflow_id: 'pr.yml',
                   event: 'pull_request_target',
-                  // For PR events, the workflow run is still in progress with this job itself.
-                  status: prEventCondition ? 'in_progress' : 'success',
+                  status: 'success',
                   exclude_pull_requests: true,
                   head_sha: pull_request.head.sha
                 })).data.workflow_runs[0]?.id ??
@@ -268,47 +257,46 @@ jobs:
               }
             }
 
-            const cutoff = new Date(await (async () => {
-              // Always run for Pull Request triggers, no cutoff since there will be a single
-              // response only anyway. 0 is the Unix epoch, so always smaller.
-              if (context.payload.pull_request?.number) return 0
-
-              // Manually triggered via UI when updatedWithin is set. Will fallthrough to the last
-              // option if the updatedWithin parameter is set to 0, which is the default.
-              const updatedWithin = Number.parseInt(process.env.UPDATED_WITHIN, 10)
-              if (updatedWithin) return new Date().getTime() - updatedWithin * 60 * 60 * 1000
-
-              // Normally a scheduled run, but could be workflow_dispatch, see above. Go back as far
-              // as the last successful run of this workflow to make sure we are not leaving anyone
-              // behind on GHA failures.
-              // Defaults to go back 1 hour on the first run.
-              return (await github.rest.actions.listWorkflowRuns({
-                ...context.repo,
-                workflow_id: 'labels.yml',
-                event: 'schedule',
-                status: 'success',
-                exclude_pull_requests: true
-              })).data.workflow_runs[0]?.created_at ?? new Date().getTime() - 1 * 60 * 60 * 1000
-            })())
-            core.info('cutoff timestamp: ' + cutoff.toISOString())
-
-            const prs = await github.paginate(
-              github.rest.pulls.list,
-              {
-                ...context.repo,
-                state: 'open',
-                sort: 'updated',
-                direction: 'desc',
-                ...prEventCondition
-              },
-              (response, done) => response.data.map(pull_request => handle(pull_request, done, cutoff))
-            );
-
-            (await Promise.allSettled(prs.flat()))
-              .filter(({ status }) => status == 'rejected')
-              .map(({ reason }) => core.setFailed(`${reason.message}\n${reason.cause.stack}`))
-
-            core.notice(`Processed ${stats.prs} PRs, made ${stats.requests + stats.artifacts} API requests and downloaded ${stats.artifacts} artifacts.`)
+            if (context.payload.pull_request) {
+              await handle(context.payload.pull_request)
+            } else {
+              const cutoff = new Date(await (async () => {
+                // Manually triggered via UI when updatedWithin is set. Will fallthrough to the last
+                // option if the updatedWithin parameter is set to 0, which is the default.
+                const updatedWithin = Number.parseInt(process.env.UPDATED_WITHIN, 10)
+                if (updatedWithin) return new Date().getTime() - updatedWithin * 60 * 60 * 1000
+
+                // Normally a scheduled run, but could be workflow_dispatch, see above. Go back as far
+                // as the last successful run of this workflow to make sure we are not leaving anyone
+                // behind on GHA failures.
+                // Defaults to go back 1 hour on the first run.
+                return (await github.rest.actions.listWorkflowRuns({
+                  ...context.repo,
+                  workflow_id: 'labels.yml',
+                  event: 'schedule',
+                  status: 'success',
+                  exclude_pull_requests: true
+                })).data.workflow_runs[0]?.created_at ?? new Date().getTime() - 1 * 60 * 60 * 1000
+              })())
+              core.info('cutoff timestamp: ' + cutoff.toISOString())
+
+              const prs = await github.paginate(
+                github.rest.pulls.list,
+                {
+                  ...context.repo,
+                  state: 'open',
+                  sort: 'updated',
+                  direction: 'desc',
+                },
+                (response, done) => response.data.map(pull_request => handle(pull_request, done, cutoff))
+              );
+
+              (await Promise.allSettled(prs.flat()))
+                .filter(({ status }) => status == 'rejected')
+                .map(({ reason }) => core.setFailed(`${reason.message}\n${reason.cause.stack}`))
+
+              core.notice(`Processed ${stats.prs} PRs, made ${stats.requests + stats.artifacts} API requests and downloaded ${stats.artifacts} artifacts.`)
+            }
             clearInterval(reservoirUpdater)
 
       - name: Log current API rate limits
