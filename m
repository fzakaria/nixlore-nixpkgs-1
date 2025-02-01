From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] workflows/periodic-merge: move fork condition to calling workflow
Date: Sat, 01 Feb 2025 10:47:01 +0000
Message-ID: <378508.patch.4c2a7e35a1be@nixpkgs.nixlore.dev>
In-Reply-To: <378508@nixpkgs.nixlore.dev>
References: <378508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378508/commits/4c2a7e35a1be08ef22407db38a3a0153a71adea4
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently the skipping needs to happen on the calling workflow,
otherwise those workflows show up as "failed" in forks instead of
skipped.

(cherry picked from commit d725592cd1d6afa5d8f261d9ab24a1f46218fb84)
---
 .github/workflows/periodic-merge-24h.yml | 1 +
 .github/workflows/periodic-merge-6h.yml  | 1 +
 .github/workflows/periodic-merge.yml     | 1 -
 3 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/.github/workflows/periodic-merge-24h.yml b/.github/workflows/periodic-merge-24h.yml
index 83d95e0b8bff..1028b64a9176 100644
--- a/.github/workflows/periodic-merge-24h.yml
+++ b/.github/workflows/periodic-merge-24h.yml
@@ -20,6 +20,7 @@ permissions:
 
 jobs:
   periodic-merge:
+    if: github.repository_owner == 'NixOS'
     strategy:
       # don't fail fast, so that all pairs are tried
       fail-fast: false
diff --git a/.github/workflows/periodic-merge-6h.yml b/.github/workflows/periodic-merge-6h.yml
index c540840c0a13..9d72539dd02e 100644
--- a/.github/workflows/periodic-merge-6h.yml
+++ b/.github/workflows/periodic-merge-6h.yml
@@ -20,6 +20,7 @@ permissions:
 
 jobs:
   periodic-merge:
+    if: github.repository_owner == 'NixOS'
     strategy:
       # don't fail fast, so that all pairs are tried
       fail-fast: false
diff --git a/.github/workflows/periodic-merge.yml b/.github/workflows/periodic-merge.yml
index cd674fd582d6..e8307308218c 100644
--- a/.github/workflows/periodic-merge.yml
+++ b/.github/workflows/periodic-merge.yml
@@ -14,7 +14,6 @@ on:
 
 jobs:
   merge:
-    if: github.repository_owner == 'NixOS'
     runs-on: ubuntu-24.04
     name: ${{ inputs.from }} → ${{ inputs.into }}
     steps:
