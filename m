From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] workflows/pr: run in pull_request context to test actions/get-merge-commit
Date: Tue, 24 Jun 2025 19:41:47 +0000
Message-ID: <419666.patch.0a3b64fd28bb@nixpkgs.nixlore.dev>
In-Reply-To: <419666@nixpkgs.nixlore.dev>
References: <419666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419666/commits/0a3b64fd28bb2395859cc56e6b03ae2abfd6b27f
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This must run in the pull_request context, otherwise changes to the
actions are not tested.
---
 .github/workflows/pr.yml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/.github/workflows/pr.yml b/.github/workflows/pr.yml
index d3a6d2a56a82..117551bb49e3 100644
--- a/.github/workflows/pr.yml
+++ b/.github/workflows/pr.yml
@@ -3,6 +3,7 @@ name: PR
 on:
   pull_request:
     paths:
+      - .github/actions/get-merge-commit/action.yml
       - .github/workflows/build.yml
       - .github/workflows/check.yml
       - .github/workflows/eval.yml
