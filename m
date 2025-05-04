From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] workflows/labeler: fix double quotes
Date: Sun, 04 May 2025 12:40:59 +0000
Message-ID: <404107.patch.cd73f139ed78@nixpkgs.nixlore.dev>
In-Reply-To: <404107@nixpkgs.nixlore.dev>
References: <404107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404107/commits/cd73f139ed7826c51fc3663955a91fe00b7138da
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because GitHub Actions doesn't like double quotes.

(cherry picked from commit 6cb93f221b91b747962cae9d1de26d99f4e1003c)
---
 .github/workflows/labels.yml | 24 ++++++++++++------------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
index 2c003bf1dec4..284905d62e0b 100644
--- a/.github/workflows/labels.yml
+++ b/.github/workflows/labels.yml
@@ -22,10 +22,10 @@ jobs:
       - uses: actions/labeler@8558fd74291d67161a8a78ce36a881fa63b766a9 # v5.0.0
         if: |
           github.event.pull_request.head.repo.owner.login != 'NixOS' || !(
-            github.head_ref == "haskell-updates" ||
-            github.head_ref == "python-updates" ||
-            github.head_ref == "staging-next" ||
-            startsWith(github.head_ref, "staging-next-")
+            github.head_ref == 'haskell-updates' ||
+            github.head_ref == 'python-updates' ||
+            github.head_ref == 'staging-next' ||
+            startsWith(github.head_ref, 'staging-next-')
           )
         with:
           repo-token: ${{ secrets.GITHUB_TOKEN }}
@@ -34,10 +34,10 @@ jobs:
       - uses: actions/labeler@8558fd74291d67161a8a78ce36a881fa63b766a9 # v5.0.0
         if: |
           github.event.pull_request.head.repo.owner.login != 'NixOS' || !(
-            github.head_ref == "haskell-updates" ||
-            github.head_ref == "python-updates" ||
-            github.head_ref == "staging-next" ||
-            startsWith(github.head_ref, "staging-next-")
+            github.head_ref == 'haskell-updates' ||
+            github.head_ref == 'python-updates' ||
+            github.head_ref == 'staging-next' ||
+            startsWith(github.head_ref, 'staging-next-')
           )
         with:
           repo-token: ${{ secrets.GITHUB_TOKEN }}
@@ -49,10 +49,10 @@ jobs:
         # the backport labels.
         if: |
           github.event.pull_request.head.repo.owner.login == 'NixOS' && (
-            github.head_ref == "haskell-updates" ||
-            github.head_ref == "python-updates" ||
-            github.head_ref == "staging-next" ||
-            startsWith(github.head_ref, "staging-next-")
+            github.head_ref == 'haskell-updates' ||
+            github.head_ref == 'python-updates' ||
+            github.head_ref == 'staging-next' ||
+            startsWith(github.head_ref, 'staging-next-')
           )
         with:
           repo-token: ${{ secrets.GITHUB_TOKEN }}
