From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] workflows/periodic-merge: support merge bases in re-usable workflow
Date: Sat, 01 Feb 2025 10:47:00 +0000
Message-ID: <378508.patch.78ff53881500@nixpkgs.nixlore.dev>
In-Reply-To: <378508@nixpkgs.nixlore.dev>
References: <378508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378508/commits/78ff538815004bc67898e6151f0b259ba8b81dd4
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ba09688dc88ac88a46a75412a1b72affcca16471)
---
 .github/workflows/periodic-merge-24h.yml      |  2 +
 .../periodic-merge-haskell-updates.yml        | 58 -------------------
 .github/workflows/periodic-merge.yml          | 17 +++++-
 3 files changed, 17 insertions(+), 60 deletions(-)
 delete mode 100644 .github/workflows/periodic-merge-haskell-updates.yml

diff --git a/.github/workflows/periodic-merge-24h.yml b/.github/workflows/periodic-merge-24h.yml
index dc45642c1478..83d95e0b8bff 100644
--- a/.github/workflows/periodic-merge-24h.yml
+++ b/.github/workflows/periodic-merge-24h.yml
@@ -32,6 +32,8 @@ jobs:
             into: staging-next-24.11
           - from: staging-next-24.11
             into: staging-24.11
+          - from: master staging
+            into: haskell-updates
     uses: ./.github/workflows/periodic-merge.yml
     with:
       from: ${{ matrix.pairs.from }}
diff --git a/.github/workflows/periodic-merge-haskell-updates.yml b/.github/workflows/periodic-merge-haskell-updates.yml
deleted file mode 100644
index cae2c12f2ae3..000000000000
--- a/.github/workflows/periodic-merge-haskell-updates.yml
+++ /dev/null
@@ -1,58 +0,0 @@
-# This action periodically merges a merge base of master and staging into haskell-updates.
-#
-# haskell-updates is based on master (so there are little unrelated failures and the cache
-# is already prepopulated), but needs to target staging due to the high amount of rebuilds
-# it typically causes. To prevent unrelated commits clattering the GitHub UI, we need to
-# take care to only merge the merge-base of master and staging into haskell-updates.
-#
-# See also https://github.com/NixOS/nixpkgs/issues/361143.
-
-name: "Periodic Merges (haskell-updates)"
-
-on:
-  schedule:
-    # * is a special character in YAML so you have to quote this string
-    # Merge every 24 hours
-    - cron:  '0 0 * * *'
-  workflow_dispatch:
-
-permissions:
-  contents: read
-
-jobs:
-  periodic-merge:
-    permissions:
-      contents: write  # for devmasx/merge-branch to merge branches
-      pull-requests: write  # for peter-evans/create-or-update-comment to create or update comment
-    if: github.repository_owner == 'NixOS'
-    runs-on: ubuntu-24.04
-    name: git merge-base master staging → haskell-updates
-    steps:
-      - uses: actions/checkout@11bd71901bbe5b1630ceea73d27597364c9af683 # v4.2.2
-        with:
-          fetch-depth: 0
-
-      # Note: If we want to do something similar for more branches, we can move this into a
-      # separate job, so we can use the matrix strategy again.
-      - name: Find merge base of master and staging
-        id: find_merge_base_step
-        run: |
-          merge_base="$(git merge-base refs/remotes/origin/master refs/remotes/origin/staging)"
-          echo "Found merge base: $merge_base" >&2
-          echo "merge_base=$merge_base" >> "$GITHUB_OUTPUT"
-
-      - name: git merge-base master staging → haskell-updates
-        uses: devmasx/merge-branch@854d3ac71ed1e9deb668e0074781b81fdd6e771f # 1.4.0
-        with:
-          type: now
-          head_to_merge: ${{ steps.find_merge_base_step.outputs.merge_base }}
-          target_branch: haskell-updates
-          github_token: ${{ secrets.GITHUB_TOKEN }}
-
-      - name: Comment on failure
-        uses: peter-evans/create-or-update-comment@71345be0265236311c031f5c7866368bd1eff043 # v4.0.0
-        if: ${{ failure() }}
-        with:
-          issue-number: 367709
-          body: |
-            Periodic merge from `${{ steps.find_merge_base_step.outputs.merge_base }}` into `haskell-updates` has [failed](https://github.com/NixOS/nixpkgs/actions/runs/${{ github.run_id }}).
diff --git a/.github/workflows/periodic-merge.yml b/.github/workflows/periodic-merge.yml
index fd65547002ac..cd674fd582d6 100644
--- a/.github/workflows/periodic-merge.yml
+++ b/.github/workflows/periodic-merge.yml
@@ -4,7 +4,7 @@ on:
   workflow_call:
     inputs:
       from:
-        description: Branch to merge into target branch.
+        description: Branch to merge into target branch. Can also be two branches separated by space to find the merge base between them.
         required: true
         type: string
       into:
@@ -20,11 +20,24 @@ jobs:
     steps:
       - uses: actions/checkout@11bd71901bbe5b1630ceea73d27597364c9af683 # v4.2.2
 
+      - name: Find merge base between two branches
+        if: contains(inputs.from, ' ')
+        id: merge_base
+        env:
+          branches: ${{ inputs.from }}
+        run: |
+          # turn into bash array, split on space
+          read -ra branches <<< "$branches"
+          git fetch --shallow-since="1 month ago" origin "${branches[@]}"
+          merge_base="$(git merge-base "refs/remotes/origin/${branches[0]}" "refs/remotes/origin/${branches[1]}")"
+          echo "Found merge base: $merge_base" >&2
+          echo "merge_base=$merge_base" >> "$GITHUB_OUTPUT"
+
       - name: ${{ inputs.from }} → ${{ inputs.into }}
         uses: devmasx/merge-branch@854d3ac71ed1e9deb668e0074781b81fdd6e771f # 1.4.0
         with:
           type: now
-          from_branch: ${{ inputs.from }}
+          from_branch: ${{ steps.merge_base.outputs.merge_base || inputs.from }}
           target_branch: ${{ inputs.into }}
           github_token: ${{ secrets.GITHUB_TOKEN }}
 
