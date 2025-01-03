From: "Silvan Mosberger" <contact@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] workflows/eval: Minor cleanup
Date: Fri, 03 Jan 2025 02:30:42 +0000
Message-ID: <370456.patch.ab248be504bc@nixpkgs.nixlore.dev>
In-Reply-To: <370456@nixpkgs.nixlore.dev>
References: <370456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370456/commits/ab248be504bc38a3ea0f7409d31109b45e619224
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ${{ }} syntax is best avoided in scripts. While it wouldn't be a
problem here, let's do this for consistency
---
 .github/workflows/eval.yml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
index a813c7297288..2e99bb17b8bb 100644
--- a/.github/workflows/eval.yml
+++ b/.github/workflows/eval.yml
@@ -293,7 +293,7 @@ jobs:
           # Request reviewers from maintainers of changed output paths
           GH_TOKEN=${{ steps.app-token.outputs.token }} gh api \
             --method POST \
-            /repos/${{ github.repository }}/pulls/${{ github.event.number }}/requested_reviewers \
+            /repos/"$REPOSITORY"/pulls/"$NUMBER"/requested_reviewers \
             --input reviewers.json
 
         env:
