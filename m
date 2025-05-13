From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] workflows/eval: fix missing dependency of tag job
Date: Tue, 13 May 2025 06:33:04 +0000
Message-ID: <406680.patch.68bcd5e6f26d@nixpkgs.nixlore.dev>
In-Reply-To: <406680@nixpkgs.nixlore.dev>
References: <406680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406680/commits/68bcd5e6f26da5cb4f75e5adb8a67441cb88fa88
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introduced in #406266.
---
 .github/workflows/eval.yml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
index c887638ab9b8..55f58bf9cbac 100644
--- a/.github/workflows/eval.yml
+++ b/.github/workflows/eval.yml
@@ -166,7 +166,7 @@ jobs:
   tag:
     name: Tag
     runs-on: ubuntu-24.04-arm
-    needs: [ process ]
+    needs: [ get-merge-commit, process ]
     if: needs.process.outputs.targetRunId
     permissions:
       pull-requests: write
