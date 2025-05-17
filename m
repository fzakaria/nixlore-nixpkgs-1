From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] workflows/eval: fix process job with author id argument
Date: Sat, 17 May 2025 21:26:42 +0000
Message-ID: <408151.patch.78b84e8d5022@nixpkgs.nixlore.dev>
In-Reply-To: <408151@nixpkgs.nixlore.dev>
References: <408151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408151/commits/78b84e8d50224d1f68787e0803d42daf0a362cfd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 57d82741184416b1ebecb2fa9627cb10b308b3cc)
(cherry picked from commit 439253015c10eba3180af715380627a6145e2aff)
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
