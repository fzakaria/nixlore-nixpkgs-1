From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] workflows/labels: fix running in pull_request context
Date: Wed, 25 Jun 2025 07:07:09 +0000
Message-ID: <419802.patch.da05ea8a051c@nixpkgs.nixlore.dev>
In-Reply-To: <419802@nixpkgs.nixlore.dev>
References: <419802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419802/commits/da05ea8a051c0c23fc0cd8e98da85bca061f69f0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When running in a pull_request context, the labels job is part of the
currently running workflow - which will never have succeeded, yet.
Apparently it could be failed already, so in this case we take *any*
workflow run, no matter its state.

(cherry picked from commit ed1fc4c6b3561fcef919ac289aaeddba37d112cc)
---
 .github/workflows/labels.yml | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
index 3abf5011a97f..c2b33ef8adba 100644
--- a/.github/workflows/labels.yml
+++ b/.github/workflows/labels.yml
@@ -152,7 +152,8 @@ jobs:
                   ...context.repo,
                   workflow_id: 'pr.yml',
                   event: 'pull_request_target',
-                  status: 'success',
+                  // In pull_request contexts the workflow is still running.
+                  status: context.payload.pull_request ? undefined : 'success',
                   exclude_pull_requests: true,
                   head_sha: pull_request.head.sha
                 })).data.workflow_runs[0]?.id ??
