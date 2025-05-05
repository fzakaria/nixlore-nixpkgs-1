From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] workflows/no-channel: run again when base changed
Date: Mon, 05 May 2025 19:55:05 +0000
Message-ID: <404464.patch.74bb5ca95dba@nixpkgs.nixlore.dev>
In-Reply-To: <404464@nixpkgs.nixlore.dev>
References: <404464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404464/commits/74bb5ca95dba3acd68882568b1cf25f7e97466df
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because of the branches filter, the job would **not** re-run when only
the base-branch was changed, thus leaving the contributor with a failed
check.

With this change, the job should be triggered and then skipped in this
case, so the check in the list should be replaced with a skip.

Note, this also means that this step will show up in every PR as
skipped, even when it was never failed before.

(cherry picked from commit 40963bf4c2ba701cd09a3b1caa333b7b32e91494)
---
 .github/workflows/no-channel.yml | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/.github/workflows/no-channel.yml b/.github/workflows/no-channel.yml
index acaa937ad936..8a0d78114613 100644
--- a/.github/workflows/no-channel.yml
+++ b/.github/workflows/no-channel.yml
@@ -4,14 +4,14 @@ on:
   pull_request_target:
     # Re-run should be triggered when the base branch is updated, instead of silently failing
     types: [opened, synchronize, reopened, edited]
-    branches:
-      - 'nixos-**'
-      - 'nixpkgs-**'
 
 permissions: {}
 
 jobs:
   fail:
+    if: |
+      startsWith(github.event.pull_request.base.ref, 'nixos-') ||
+      startsWith(github.event.pull_request.base.ref, 'nixpkgs-')
     name: "This PR is is targeting a channel branch"
     runs-on: ubuntu-24.04
     steps:
