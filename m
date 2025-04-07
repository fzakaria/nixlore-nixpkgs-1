From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] ci: format CI files
Date: Mon, 07 Apr 2025 20:45:24 +0000
Message-ID: <396914.patch.6739a0a33d99@nixpkgs.nixlore.dev>
In-Reply-To: <396914@nixpkgs.nixlore.dev>
References: <396914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396914/commits/6739a0a33d9969649f3e0cfb2abe5a7ef9797c57
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/check-cherry-picks.yml       | 6 +++---
 .github/workflows/check-maintainers-sorted.yml | 2 +-
 .github/workflows/check-shell.yml              | 4 ++--
 .github/workflows/codeowners-v2.yml            | 2 +-
 .github/workflows/eval-lib-tests.yml           | 4 ++--
 .github/workflows/eval.yml                     | 8 ++++----
 .github/workflows/manual-nixpkgs-v2.yml        | 8 ++++----
 .github/workflows/no-channel.yml               | 4 ++--
 .github/workflows/periodic-merge-24h.yml       | 2 +-
 .github/workflows/periodic-merge-6h.yml        | 2 +-
 10 files changed, 21 insertions(+), 21 deletions(-)

diff --git a/.github/workflows/check-cherry-picks.yml b/.github/workflows/check-cherry-picks.yml
index 1759aa5833b2..2980688483a5 100644
--- a/.github/workflows/check-cherry-picks.yml
+++ b/.github/workflows/check-cherry-picks.yml
@@ -3,9 +3,9 @@ name: "Check cherry-picks"
 on:
   pull_request_target:
     branches:
-      - 'release-**'
-      - 'staging-**'
-      - '!staging-next'
+      - "release-**"
+      - "staging-**"
+      - "!staging-next"
 
 permissions: {}
 
diff --git a/.github/workflows/check-maintainers-sorted.yml b/.github/workflows/check-maintainers-sorted.yml
index d69813c62c97..304e86837872 100644
--- a/.github/workflows/check-maintainers-sorted.yml
+++ b/.github/workflows/check-maintainers-sorted.yml
@@ -3,7 +3,7 @@ name: "Check that maintainer list is sorted"
 on:
   pull_request_target:
     paths:
-      - 'maintainers/maintainer-list.nix'
+      - "maintainers/maintainer-list.nix"
 
 permissions: {}
 
diff --git a/.github/workflows/check-shell.yml b/.github/workflows/check-shell.yml
index 2ba1ec405d71..99a0c9423b9c 100644
--- a/.github/workflows/check-shell.yml
+++ b/.github/workflows/check-shell.yml
@@ -3,8 +3,8 @@ name: "Check shell"
 on:
   pull_request_target:
     paths:
-      - 'shell.nix'
-      - 'ci/**'
+      - "shell.nix"
+      - "ci/**"
 
 permissions: {}
 
diff --git a/.github/workflows/codeowners-v2.yml b/.github/workflows/codeowners-v2.yml
index 7b97922104bb..c841aa055e17 100644
--- a/.github/workflows/codeowners-v2.yml
+++ b/.github/workflows/codeowners-v2.yml
@@ -51,7 +51,7 @@ jobs:
         with:
           # This cache is for the nixpkgs repo checks and should not be trusted or used elsewhere.
           name: nixpkgs-ci
-          authToken: '${{ secrets.CACHIX_AUTH_TOKEN }}'
+          authToken: "${{ secrets.CACHIX_AUTH_TOKEN }}"
 
       # Important: Because we use pull_request_target, this checks out the base branch of the PR, not the PR itself.
       # We later build and run code from the base branch with access to secrets,
diff --git a/.github/workflows/eval-lib-tests.yml b/.github/workflows/eval-lib-tests.yml
index 47bfa61d4c9c..c440f55f8a1e 100644
--- a/.github/workflows/eval-lib-tests.yml
+++ b/.github/workflows/eval-lib-tests.yml
@@ -3,8 +3,8 @@ name: "Building Nixpkgs lib-tests"
 on:
   pull_request_target:
     paths:
-      - 'lib/**'
-      - 'maintainers/**'
+      - "lib/**"
+      - "maintainers/**"
 
 permissions: {}
 
diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
index 44b5cabbd4b6..e9103071efd2 100644
--- a/.github/workflows/eval.yml
+++ b/.github/workflows/eval.yml
@@ -62,7 +62,7 @@ jobs:
   eval-aliases:
     name: Eval nixpkgs with aliases enabled
     runs-on: ubuntu-24.04
-    needs: [ get-merge-commit ]
+    needs: [get-merge-commit]
     steps:
       - name: Check out the PR at the test merge commit
         uses: actions/checkout@11bd71901bbe5b1630ceea73d27597364c9af683 # v4.2.2
@@ -85,7 +85,7 @@ jobs:
   outpaths:
     name: Outpaths
     runs-on: ubuntu-24.04
-    needs: [ attrs, get-merge-commit ]
+    needs: [attrs, get-merge-commit]
     strategy:
       fail-fast: false
       matrix:
@@ -134,7 +134,7 @@ jobs:
   process:
     name: Process
     runs-on: ubuntu-24.04
-    needs: [ outpaths, attrs, get-merge-commit ]
+    needs: [outpaths, attrs, get-merge-commit]
     outputs:
       targetRunId: ${{ steps.targetRunId.outputs.targetRunId }}
     steps:
@@ -236,7 +236,7 @@ jobs:
   tag:
     name: Tag
     runs-on: ubuntu-24.04
-    needs: [ attrs, process ]
+    needs: [attrs, process]
     if: needs.process.outputs.targetRunId
     permissions:
       pull-requests: write
diff --git a/.github/workflows/manual-nixpkgs-v2.yml b/.github/workflows/manual-nixpkgs-v2.yml
index 874f6c3ef58e..891409865355 100644
--- a/.github/workflows/manual-nixpkgs-v2.yml
+++ b/.github/workflows/manual-nixpkgs-v2.yml
@@ -5,9 +5,9 @@ on:
     branches:
       - master
     paths:
-      - 'doc/**'
-      - 'lib/**'
-      - 'pkgs/tools/nix/nixdoc/**'
+      - "doc/**"
+      - "lib/**"
+      - "pkgs/tools/nix/nixdoc/**"
 
 permissions: {}
 
@@ -29,7 +29,7 @@ jobs:
         with:
           # This cache is for the nixpkgs repo checks and should not be trusted or used elsewhere.
           name: nixpkgs-ci
-          authToken: '${{ secrets.CACHIX_AUTH_TOKEN }}'
+          authToken: "${{ secrets.CACHIX_AUTH_TOKEN }}"
 
       - name: Building Nixpkgs manual
         run: NIX_PATH=nixpkgs=$(pwd) nix-build --option restrict-eval true pkgs/top-level/release.nix -A manual -A manual.tests
diff --git a/.github/workflows/no-channel.yml b/.github/workflows/no-channel.yml
index acaa937ad936..023158c1fd65 100644
--- a/.github/workflows/no-channel.yml
+++ b/.github/workflows/no-channel.yml
@@ -5,8 +5,8 @@ on:
     # Re-run should be triggered when the base branch is updated, instead of silently failing
     types: [opened, synchronize, reopened, edited]
     branches:
-      - 'nixos-**'
-      - 'nixpkgs-**'
+      - "nixos-**"
+      - "nixpkgs-**"
 
 permissions: {}
 
diff --git a/.github/workflows/periodic-merge-24h.yml b/.github/workflows/periodic-merge-24h.yml
index 9090eb17a965..f96acf12be07 100644
--- a/.github/workflows/periodic-merge-24h.yml
+++ b/.github/workflows/periodic-merge-24h.yml
@@ -11,7 +11,7 @@ on:
   schedule:
     # * is a special character in YAML so you have to quote this string
     # Merge every 24 hours
-    - cron:  '0 0 * * *'
+    - cron: "0 0 * * *"
   workflow_dispatch:
 
 permissions: {}
diff --git a/.github/workflows/periodic-merge-6h.yml b/.github/workflows/periodic-merge-6h.yml
index f7ffec99a4df..6cb3f99ff35e 100644
--- a/.github/workflows/periodic-merge-6h.yml
+++ b/.github/workflows/periodic-merge-6h.yml
@@ -11,7 +11,7 @@ on:
   schedule:
     # * is a special character in YAML so you have to quote this string
     # Merge every 6 hours
-    - cron:  '0 */6 * * *'
+    - cron: "0 */6 * * *"
   workflow_dispatch:
 
 permissions: {}
