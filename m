From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] workflows/{editorconfig,nix-parse}: run against release branches
Date: Sat, 11 Jan 2025 14:12:10 +0000
Message-ID: <372939.patch.a76426214b99@nixpkgs.nixlore.dev>
In-Reply-To: <372939@nixpkgs.nixlore.dev>
References: <372939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372939/commits/a76426214b99d82401944bf4afc0208b5fa16964
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems odd to exclude PRs against release branches for those checks -
especially when not excluding PRs against staging-** variants at the
same time.

(cherry picked from commit 58f8c536c66e6e6d62978885caf61d276df872d6)
---
 .github/workflows/editorconfig-v2.yml | 2 --
 .github/workflows/nix-parse-v2.yml    | 2 --
 2 files changed, 4 deletions(-)

diff --git a/.github/workflows/editorconfig-v2.yml b/.github/workflows/editorconfig-v2.yml
index 180fd9fbb2c5..ecf0a075430e 100644
--- a/.github/workflows/editorconfig-v2.yml
+++ b/.github/workflows/editorconfig-v2.yml
@@ -3,8 +3,6 @@ name: "Checking EditorConfig v2"
 on:
   # avoids approving first time contributors
   pull_request_target:
-    branches-ignore:
-      - 'release-**'
 
 permissions:
   pull-requests: read
diff --git a/.github/workflows/nix-parse-v2.yml b/.github/workflows/nix-parse-v2.yml
index f3e5590a9efa..71d5a29af776 100644
--- a/.github/workflows/nix-parse-v2.yml
+++ b/.github/workflows/nix-parse-v2.yml
@@ -3,8 +3,6 @@ name: "Check whether nix files are parseable v2"
 on:
   # avoids approving first time contributors
   pull_request_target:
-    branches-ignore:
-      - 'release-**'
 
 permissions:
   pull-requests: read
