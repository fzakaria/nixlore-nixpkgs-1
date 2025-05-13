From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] workflows/eval: fix missing dependency of tag job
Date: Tue, 13 May 2025 06:41:52 +0000
Message-ID: <406681.patch.bcc5ea50719c@nixpkgs.nixlore.dev>
In-Reply-To: <406681@nixpkgs.nixlore.dev>
References: <406681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406681/commits/bcc5ea50719c1958ae89b9eef123fe2370f6afb1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introduced in #406266.

(cherry picked from commit 68bcd5e6f26da5cb4f75e5adb8a67441cb88fa88)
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
