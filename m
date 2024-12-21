From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] workflows/eval: evaluate all systems to completion on failure
Date: Sat, 21 Dec 2024 13:39:39 +0000
Message-ID: <367108.patch.a9dbb26f48d0@nixpkgs.nixlore.dev>
In-Reply-To: <367108@nixpkgs.nixlore.dev>
References: <367108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367108/commits/a9dbb26f48d0075ffb3b4aa776c7e9728c42ff55
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failing fast hides system-specific evaluation failures, because all of
the currently 4 jobs appear as failed.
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
