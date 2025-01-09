From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] workflows/eval: no maintainer reviews in draft mode
Date: Thu, 09 Jan 2025 20:38:36 +0000
Message-ID: <372479.patch.21b5113509a4@nixpkgs.nixlore.dev>
In-Reply-To: <372479@nixpkgs.nixlore.dev>
References: <372479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372479/commits/21b5113509a4701926a229b1c7cd6b79d6b3ec47
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/eval.yml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
index dcb664c6fa8e..79384daa6b3e 100644
--- a/.github/workflows/eval.yml
+++ b/.github/workflows/eval.yml
@@ -2,6 +2,7 @@ name: Eval
 
 on:
   pull_request_target:
+    types: [opened, ready_for_review, synchronize, reopened]
   push:
     # Keep this synced with ci/request-reviews/dev-branches.txt
     branches:
@@ -334,3 +335,5 @@ jobs:
           REPOSITORY: ${{ github.repository }}
           NUMBER: ${{ github.event.number }}
           AUTHOR: ${{ github.event.pull_request.user.login }}
+          # Don't request reviewers on draft PRs
+          DRY_MODE: ${{ github.event.pull_request.draft && '1' || '' }}
