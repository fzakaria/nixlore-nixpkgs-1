From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/19] workflows/eval: evaluate all systems to completion on failure
Date: Wed, 01 Jan 2025 09:50:05 +0000
Message-ID: <369914.patch.bf9c1332ee20@nixpkgs.nixlore.dev>
In-Reply-To: <369914@nixpkgs.nixlore.dev>
References: <369914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369914/commits/bf9c1332ee20c5fd5cf3d25aa84f5d6fd738069d
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failing fast hides system-specific evaluation failures, because all of
the currently 4 jobs appear as failed.

(cherry picked from commit a9dbb26f48d0075ffb3b4aa776c7e9728c42ff55)
---
 .github/workflows/eval.yml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
index 97130b8be323..34f4d07d47cf 100644
--- a/.github/workflows/eval.yml
+++ b/.github/workflows/eval.yml
@@ -81,6 +81,7 @@ jobs:
     runs-on: ubuntu-latest
     needs: [ attrs, get-merge-commit ]
     strategy:
+      fail-fast: false
       matrix:
         system: ${{ fromJSON(needs.attrs.outputs.systems) }}
     steps:
