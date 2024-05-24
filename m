From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git: re-enable test t1700-split-index "null sha1"
Date: Fri, 24 May 2024 11:00:03 +0000
Message-ID: <314258.patch.0534fd7c5764@nixpkgs.nixlore.dev>
In-Reply-To: <314258@nixpkgs.nixlore.dev>
References: <314258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314258/commits/0534fd7c576409cab7a5af867b748812ab0cff75
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Git test t1700 was disabled for Git v2.18.0 in 6dda53ad2236 (git: add
install checks, 2018-04-13).  I've confirmed it's now working, at least
on x86_64 Linux, with Git v2.45.1, so re-enable the test.
---
 pkgs/applications/version-management/git/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/applications/version-management/git/default.nix b/pkgs/applications/version-management/git/default.nix
index d7f738adee51..9803447f6d09 100644
--- a/pkgs/applications/version-management/git/default.nix
+++ b/pkgs/applications/version-management/git/default.nix
@@ -327,11 +327,6 @@ stdenv.mkDerivation (finalAttrs: {
     # Disable sendmail tests
     disable_test t9001-send-email
   '' + ''
-    # XXX: I failed to understand why this one fails.
-    # Could someone try to re-enable it on the next release ?
-    # Tested to fail: 2.18.0 and 2.19.0
-    disable_test t1700-split-index "null sha1"
-
     # Flaky tests:
     disable_test t5319-multi-pack-index
     disable_test t6421-merge-partial-clone
