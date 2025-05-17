From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] workflows/eval: fix process job with author id argument
Date: Sat, 17 May 2025 21:03:26 +0000
Message-ID: <408140.patch.57d827411844@nixpkgs.nixlore.dev>
In-Reply-To: <408140@nixpkgs.nixlore.dev>
References: <408140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408140/commits/57d82741184416b1ebecb2fa9627cb10b308b3cc
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/eval.yml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
index 994bb4bbf8cf..ecb763043425 100644
--- a/.github/workflows/eval.yml
+++ b/.github/workflows/eval.yml
@@ -154,7 +154,7 @@ jobs:
             --arg beforeResultDir ./targetResult \
             --arg afterResultDir "$(realpath prResult)" \
             --arg touchedFilesJson ./touched-files.json \
-            --arg githubAuthorId "$AUTHOR_ID" \
+            --argstr githubAuthorId "$AUTHOR_ID" \
             -o comparison
 
           cat comparison/step-summary.md >> "$GITHUB_STEP_SUMMARY"
