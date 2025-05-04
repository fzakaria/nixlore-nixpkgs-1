From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] workflows/backport: avoid broken korthout/backport-action output
Date: Sun, 04 May 2025 17:19:24 +0000
Message-ID: <404159.patch.2480e356dc93@nixpkgs.nixlore.dev>
In-Reply-To: <404159@nixpkgs.nixlore.dev>
References: <404159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404159/commits/2480e356dc9309a48389aacb80f4bdd8fd2a0897
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somehow, the was_successful output didn't work correctly. It's hard to
imagine that the created_pull_numbers output fails the same way,
because... when the backport action fails there **are no pull request
numbers**.
---
 .github/workflows/backport.yml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.github/workflows/backport.yml b/.github/workflows/backport.yml
index fe86eb75cac4..a0dff5db81cb 100644
--- a/.github/workflows/backport.yml
+++ b/.github/workflows/backport.yml
@@ -46,7 +46,7 @@ jobs:
               * Even as a non-commiter, if you find that it is not acceptable, leave a comment.
 
       - name: "Add 'has: port to stable' label"
-        if: steps.backport.outputs.was_successful
+        if: steps.backport.outputs.created_pull_numbers != ''
         env:
           GH_TOKEN: ${{ steps.app-token.outputs.token }}
           REPOSITORY: ${{ github.repository }}
