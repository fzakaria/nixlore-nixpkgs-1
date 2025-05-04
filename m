From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] labels: add workflow related labels
Date: Sun, 04 May 2025 12:40:57 +0000
Message-ID: <404107.patch.eee2efdbbaa5@nixpkgs.nixlore.dev>
In-Reply-To: <404107@nixpkgs.nixlore.dev>
References: <404107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404107/commits/eee2efdbbaa5542048d772c0bc22a098c3478450
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds some labels related to the higher level workflows of
developing nixpkgs:
- "4.workflow: backport" can be used to filter everything targeting the
stable branches, both release-XX.YY or staging-XX.YY.
- "4.workflow: package set updates" can be used to filter the
haskell/python package set PRs. Can be combined with "6.topic: haskell"
or "6.topic: python".
- "4.workflow: staging" can be used to filter for all staging-next PRs,
both to master and release branches.

(cherry picked from commit 5ed0205f6a9f6b1939c5b9caf835c368b578fb62)
---
 .github/labeler-protected-branches.yml | 11 +++++++++++
 .github/labeler.yml                    |  6 ++++++
 2 files changed, 17 insertions(+)

diff --git a/.github/labeler-protected-branches.yml b/.github/labeler-protected-branches.yml
index 9e2af0e06bde..b8c0af693338 100644
--- a/.github/labeler-protected-branches.yml
+++ b/.github/labeler-protected-branches.yml
@@ -1,6 +1,17 @@
 # This file is used by .github/workflows/labels.yml
 # This version is only run for Pull Requests from protected branches like staging-next, haskell-updates or python-updates.
 
+"4.workflow: package set update":
+  - any:
+    - head-branch:
+      - '-updates$'
+
+"4.workflow: staging":
+  - any:
+    - head-branch:
+      - '^staging-next$'
+      - '^staging-next-'
+
 "6.topic: haskell":
   - any:
     - head-branch:
diff --git a/.github/labeler.yml b/.github/labeler.yml
index 3c8399fde8de..46f54e3868b9 100644
--- a/.github/labeler.yml
+++ b/.github/labeler.yml
@@ -1,6 +1,12 @@
 # This file is used by .github/workflows/labels.yml
 # This version uses `sync-labels: true`, meaning that a non-match will remove the label
 
+"4.workflow: backport":
+  - any:
+    - base-branch:
+      - '^release-'
+      - '^staging-'
+
 # NOTE: bsd, darwin and cross-compilation labels are handled by ofborg
 "6.topic: agda":
   - any:
