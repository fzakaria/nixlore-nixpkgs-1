From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] OWNERS: simplify workflow/ci owners
Date: Fri, 13 Jun 2025 10:36:15 +0000
Message-ID: <416417.patch.af4ff1313e70@nixpkgs.nixlore.dev>
In-Reply-To: <416417@nixpkgs.nixlore.dev>
References: <416417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416417/commits/af4ff1313e70189896a793dcff3215136fa7f368
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current setup causes the Security team and the other owners of
.github/workflows to **not** be pinged for the
check-format/codeowners-v2/nixpkgs-vet workflows. This was highly likely
unintended when adding those additional rules, so removing them.

Also, we have some owners looking after `workflows/`, but not `ci/` -
and some the other way around. This doesn't make much sense to me, since
both parts depend on each other very much.

(cherry picked from commit b98e7bb95a1e66d951a9c517cadb151694358bad)
---
 ci/OWNERS | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/ci/OWNERS b/ci/OWNERS
index 980151acfe70..4e2d07891c5d 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -14,12 +14,10 @@
 # Processing of this file is implemented in workflows/codeowners-v2.yml
 
 # CI
-/.github/workflows @NixOS/Security @Mic92 @zowoq @infinisil
-/.github/workflows/check-format.yml @infinisil
-/.github/workflows/nixpkgs-vet.yml @infinisil @philiptaron
-/.github/workflows/codeowners-v2.yml @infinisil
-/ci @infinisil @philiptaron @NixOS/Security
-/ci/OWNERS @infinisil @philiptaron
+/.github/actions                        @NixOS/Security @Mic92 @zowoq @infinisil @azuwis @wolfgangwalther @philiptaron
+/.github/workflows                      @NixOS/Security @Mic92 @zowoq @infinisil @azuwis @wolfgangwalther @philiptaron
+/ci                                     @NixOS/Security @Mic92 @zowoq @infinisil @azuwis @wolfgangwalther @philiptaron
+/ci/OWNERS                              @infinisil @philiptaron
 
 # Development support
 /.editorconfig @Mic92 @zowoq
