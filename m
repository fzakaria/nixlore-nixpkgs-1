From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 59/87] Revert "git-annex: apply workaround for test failure with git 2.50"
Date: Thu, 10 Jul 2025 21:34:56 +0000
Message-ID: <424162.patch.32d8dd2326dd@nixpkgs.nixlore.dev>
In-Reply-To: <424162@nixpkgs.nixlore.dev>
References: <424162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424162/commits/32d8dd2326dd345178b537434ac55e7847047766
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 75542a9b8781b58538ec3755fdc3816c67c7a166.

Reason for revert: haskell-updates already contains the git-annex
release that contains this fix.
---
 .../haskell-modules/configuration-common.nix         | 12 ------------
 1 file changed, 12 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 9a6bddc1130d..605e705745d0 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -566,18 +566,6 @@ with haskellLib;
           # TODO(@sternenseemann): submit upstreamable patch resolving this
           # (this should be possible by also taking PREFIX into account).
           ./patches/git-annex-no-usr-prefix.patch
-
-          # Pick fix for git 2.50 related test suite failures from 10.20250630
-          # https://git-annex.branchable.com/bugs/test_suite_fail_with_git_2.50/
-          (pkgs.fetchpatch {
-            name = "git-annex-workaround-for-git-2.50.patch";
-            url = "https://git.joeyh.name/index.cgi/git-annex.git/patch/?id=fb155b1e3e59cc1f9cf8a4fe7d47cba49d1c81af";
-            sha256 = "sha256-w6eXW0JqshXTd0/tNPZ0fOW2SVmA90G5eFhsd9y05BI=";
-            excludes = [
-              "doc/**"
-              "CHANGELOG"
-            ];
-          })
         ];
 
         postPatch = ''
