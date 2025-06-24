From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] workflows/labels: manage stale label for pull requests
Date: Tue, 24 Jun 2025 13:40:19 +0000
Message-ID: <419564.patch.ca58ffb9198f@nixpkgs.nixlore.dev>
In-Reply-To: <419564@nixpkgs.nixlore.dev>
References: <419564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419564/commits/ca58ffb9198fe2da4c6131571a206e05f62fa52c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This manages the `2. status: stale` label for pull requests only (not
issues, yet) with the following conditions:
- The last event on the timeline of the Pull Request counts.
- Labeling and unlabeling of any kind are ignored.
- Older than 180 days are stale.
- Security labeled PRs are never stale.

To handle this label correctly, it's important to go through all pull
requests. Any approach to limit the list of PRs via search are not going
to work:
- Filtering by `updated` is not going to work, because it includes the
last time that *a label was set* on the PR. To actually find out whether
a PR is stale or not, the timeline of events needs to be looked at.
- Filtering by an existing stale label is not going to work either,
because such a label might have been added manually and thus breaking
the rules we set up here. Thus any existing label needs to be confirmed
as well.

(cherry picked from commit 58dd9630c38123707c6acd97fb65f33f36c70af1)
---
 .github/workflows/labels.yml | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
index dc1c9344717f..99a5dcf7004d 100644
--- a/.github/workflows/labels.yml
+++ b/.github/workflows/labels.yml
@@ -215,11 +215,28 @@ jobs:
                   .map(review => review.user?.id)
                 )
 
+                const latest_event_at = new Date(
+                  (await github.paginate(
+                    github.rest.issues.listEventsForTimeline,
+                    {
+                      ...context.repo,
+                      issue_number,
+                      per_page: 100
+                    }
+                  ))
+                  // We also ignore base_ref_force_pushed, which will not happen in nixpkgs, but
+                  // is very useful for testing in forks.
+                  .findLast(({ event }) => !['labeled', 'unlabeled', 'base_ref_force_pushed'].includes(event))
+                  ?.created_at ?? item.created_at
+                )
+                const stale_at = new Date(new Date().setDate(new Date().getDate() - 180))
+
                 // Manage most of the labels, without eval results
                 const after = Object.assign(
                   {},
                   before,
                   {
+                    '2.status: stale': !before['1.severity: security'] && latest_event_at < stale_at,
                     '12.approvals: 1': approvals.size == 1,
                     '12.approvals: 2': approvals.size == 2,
                     '12.approvals: 3+': approvals.size >= 3,
