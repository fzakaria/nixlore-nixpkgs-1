From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] workflows/backport: fix concurrent jobs cancelling each other
Date: Sat, 12 Jul 2025 16:37:17 +0000
Message-ID: <424637.patch.10d378b99021@nixpkgs.nixlore.dev>
In-Reply-To: <424637@nixpkgs.nixlore.dev>
References: <424637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424637/commits/10d378b9902195c37358760b54406840ab9e1371
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When a PR is merged and labeled afterwards - with a non-backport label -
the following will happen:
- The first backport job is triggered on the merge.
- The second backport job is triggered on the label event.
- The second job will cancel the first one due to the concurrency group.
- The second job will cancel itself because the label event didn't
contain a backport label.

Both jobs end up cancelled and no backport happens.

We made the backport action idempotent upstream a while ago, so we don't
need to cancel those actions. Instead, we'll run all of them -
subsequent actions running through will just stay silent anyway.

(cherry picked from commit 58a3001a3a1220882a95dd97f8d4032270c33a3f)
---
 .github/workflows/backport.yml | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/.github/workflows/backport.yml b/.github/workflows/backport.yml
index c0b92a986c7c..709d8a6edd8f 100644
--- a/.github/workflows/backport.yml
+++ b/.github/workflows/backport.yml
@@ -9,10 +9,6 @@ on:
   pull_request_target:
     types: [closed, labeled]
 
-concurrency:
-  group: backport-${{ github.workflow }}-${{ github.event_name }}-${{ github.event.pull_request.number || github.run_id }}
-  cancel-in-progress: true
-
 permissions:
   contents: read
   issues: write
