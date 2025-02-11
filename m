From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] workflows/eval-lib-tests: Run on maintainer changes
Date: Tue, 11 Feb 2025 21:23:06 +0000
Message-ID: <381283.patch.1e72ad28e03c@nixpkgs.nixlore.dev>
In-Reply-To: <381283@nixpkgs.nixlore.dev>
References: <381283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381283/commits/1e72ad28e03c07f48a5afed0f022c28b252a04d1
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The lib tests also check maintainers, not doing so can cause problems: https://github.com/NixOS/nixpkgs/pull/379894
---
 .github/workflows/eval-lib-tests.yml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/.github/workflows/eval-lib-tests.yml b/.github/workflows/eval-lib-tests.yml
index 065fe8fdb282..f0f5fbf376c2 100644
--- a/.github/workflows/eval-lib-tests.yml
+++ b/.github/workflows/eval-lib-tests.yml
@@ -4,6 +4,7 @@ on:
   pull_request_target:
     paths:
       - 'lib/**'
+      - 'maintainers/**'
 
 permissions: {}
 
