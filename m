From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] workflows: make requested permissions explicit for create-github-app-token
Date: Sat, 26 Apr 2025 09:27:13 +0000
Message-ID: <401983.patch.c80556f3ae42@nixpkgs.nixlore.dev>
In-Reply-To: <401983@nixpkgs.nixlore.dev>
References: <401983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401983/commits/c80556f3ae427a0e8cb7a4999a0bc2c6e949c265
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves #396875

(cherry picked from commit 40528439f3b8423d5e5bad7efb8ecee198159952)
---
 .github/workflows/backport.yml       | 2 ++
 .github/workflows/codeowners-v2.yml  | 5 +++++
 .github/workflows/eval.yml           | 3 +++
 .github/workflows/periodic-merge.yml | 2 ++
 4 files changed, 12 insertions(+)

diff --git a/.github/workflows/backport.yml b/.github/workflows/backport.yml
index 12731f8d80a1..bbc18fdeebea 100644
--- a/.github/workflows/backport.yml
+++ b/.github/workflows/backport.yml
@@ -24,6 +24,8 @@ jobs:
         with:
           app-id: ${{ vars.NIXPKGS_CI_APP_ID }}
           private-key: ${{ secrets.NIXPKGS_CI_APP_PRIVATE_KEY }}
+          permission-contents: write
+          permission-pull-requests: write
 
       - uses: actions/checkout@11bd71901bbe5b1630ceea73d27597364c9af683 # v4.2.2
         with:
diff --git a/.github/workflows/codeowners-v2.yml b/.github/workflows/codeowners-v2.yml
index 7b97922104bb..d2b33755687e 100644
--- a/.github/workflows/codeowners-v2.yml
+++ b/.github/workflows/codeowners-v2.yml
@@ -68,6 +68,8 @@ jobs:
         with:
           app-id: ${{ vars.OWNER_RO_APP_ID }}
           private-key: ${{ secrets.OWNER_RO_APP_PRIVATE_KEY }}
+          permission-administration: read
+          permission-members: read
 
       - uses: actions/checkout@11bd71901bbe5b1630ceea73d27597364c9af683 # v4.2.2
         with:
@@ -101,6 +103,9 @@ jobs:
         with:
           app-id: ${{ vars.OWNER_APP_ID }}
           private-key: ${{ secrets.OWNER_APP_PRIVATE_KEY }}
+          permission-administration: read
+          permission-members: read
+          permission-pull-requests: write
 
       - name: Build review request package
         run: nix-build ci -A requestReviews
diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
index 44b5cabbd4b6..cf4b06557756 100644
--- a/.github/workflows/eval.yml
+++ b/.github/workflows/eval.yml
@@ -249,6 +249,9 @@ jobs:
         with:
           app-id: ${{ vars.OWNER_APP_ID }}
           private-key: ${{ secrets.OWNER_APP_PRIVATE_KEY }}
+          permission-administration: read
+          permission-members: read
+          permission-pull-requests: write
 
       - name: Download process result
         uses: actions/download-artifact@fa0a91b85d4f404e444e00e005971372dc801d16 # v4.1.8
diff --git a/.github/workflows/periodic-merge.yml b/.github/workflows/periodic-merge.yml
index a64983022777..4a083b050e22 100644
--- a/.github/workflows/periodic-merge.yml
+++ b/.github/workflows/periodic-merge.yml
@@ -24,6 +24,8 @@ jobs:
         with:
           app-id: ${{ vars.NIXPKGS_CI_APP_ID }}
           private-key: ${{ secrets.NIXPKGS_CI_APP_PRIVATE_KEY }}
+          permission-contents: write
+          permission-pull-requests: write
 
       - uses: actions/checkout@11bd71901bbe5b1630ceea73d27597364c9af683 # v4.2.2
 
