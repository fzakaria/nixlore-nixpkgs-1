From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] workflows/labels: fix stale label
Date: Wed, 25 Jun 2025 07:07:23 +0000
Message-ID: <419803.patch.770aadc50692@nixpkgs.nixlore.dev>
In-Reply-To: <419803@nixpkgs.nixlore.dev>
References: <419803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419803/commits/770aadc50692fd38cf0748651276af6db4b0eb13
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To set the stale label properly, we need to consider the right timeline
events only - and their respective relevant timestamps.

(cherry picked from commit d5072dd3444b7da967eecd6c6b35687cfde444c6)
---
 .github/workflows/labels.yml | 29 +++++++++++++++++++++++++----
 1 file changed, 25 insertions(+), 4 deletions(-)

diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
index c3bc9301f67f..3abf5011a97f 100644
--- a/.github/workflows/labels.yml
+++ b/.github/workflows/labels.yml
@@ -226,11 +226,32 @@ jobs:
                       per_page: 100
                     }
                   ))
-                  // We also ignore base_ref_force_pushed, which will not happen in nixpkgs, but
-                  // is very useful for testing in forks.
-                  .findLast(({ event }) => !['labeled', 'unlabeled', 'base_ref_force_pushed'].includes(event))
-                  ?.created_at ?? item.created_at
+                  .filter(({ event }) => [
+                    // These events are hand-picked from:
+                    //   https://docs.github.com/en/rest/using-the-rest-api/issue-event-types?apiVersion=2022-11-28
+                    // Each of those causes a PR/issue to *not* be considered as stale anymore.
+                    // Most of these use created_at.
+                    'assigned',
+                    'commented', // uses updated_at, because that could be > created_at
+                    'committed', // uses committer.date
+                    'head_ref_force_pushed',
+                    'milestoned',
+                    'pinned',
+                    'ready_for_review',
+                    'renamed',
+                    'reopened',
+                    'review_dismissed',
+                    'review_requested',
+                    'reviewed', // uses submitted_at
+                    'unlocked',
+                    'unmarked_as_duplicate',
+                  ].includes(event))
+                  .map(({ created_at, updated_at, committer, submitted_at }) => new Date(updated_at ?? created_at ?? submitted_at ?? committer.date))
+                  .sort()
+                  .reverse()
+                  .at(0) ?? item.created_at
                 )
+
                 const stale_at = new Date(new Date().setDate(new Date().getDate() - 180))
 
                 // Manage most of the labels, without eval results
