From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] workflows/eval-lib-tests: Run on maintainer changes
Date: Wed, 12 Feb 2025 04:16:37 +0000
Message-ID: <381348.patch.05f7650b454c@nixpkgs.nixlore.dev>
In-Reply-To: <381348@nixpkgs.nixlore.dev>
References: <381348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381348/commits/05f7650b454cfb0647b288977687951956f743a3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The lib tests also check maintainers, not doing so can cause problems: https://github.com/NixOS/nixpkgs/pull/379894

(cherry picked from commit ec32f93eb220a5ddc34bdc04dbe6d5b9fdf07dc0)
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
 
