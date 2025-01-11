From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] workflows/eval: remove non-required "needs: attrs"
Date: Sat, 11 Jan 2025 14:12:08 +0000
Message-ID: <372939.patch.c2b36c94a27a@nixpkgs.nixlore.dev>
In-Reply-To: <372939@nixpkgs.nixlore.dev>
References: <372939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372939/commits/c2b36c94a27a578be57a74bde4d084840eeacd90
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The eval-aliases job is independent of attrs already.

(cherry picked from commit 94c4c7bd3b886b7dcd408d01f60ad9964c6ef62b)
---
 .github/workflows/eval.yml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
index 152a1b5d3468..38024c448712 100644
--- a/.github/workflows/eval.yml
+++ b/.github/workflows/eval.yml
@@ -61,7 +61,7 @@ jobs:
   eval-aliases:
     name: Eval nixpkgs with aliases enabled
     runs-on: ubuntu-24.04
-    needs: [ attrs, get-merge-commit ]
+    needs: [ get-merge-commit ]
     steps:
       - name: Check out the PR at the test merge commit
         uses: actions/checkout@11bd71901bbe5b1630ceea73d27597364c9af683 # v4.2.2
