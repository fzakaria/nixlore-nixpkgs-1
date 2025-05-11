From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/15] workflows/check-format: add actionlint
Date: Sun, 11 May 2025 10:28:52 +0000
Message-ID: <406136.patch.18a610133c9a@nixpkgs.nixlore.dev>
In-Reply-To: <406136@nixpkgs.nixlore.dev>
References: <406136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406136/commits/18a610133c9adb339e99070d73d790ae564a3fd5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added a lint-action.sh script in .github/workflows a while ago while
fixing some warnings. But I haven't run it myself ever since. This needs
to be part of CI to make any use of it.

(cherry picked from commit 8b65ba5b8e84927f2f0803f0981d075a9739f550)
---
 .github/workflows/eval.yml        | 2 +-
 .github/workflows/lint-actions.sh | 7 -------
 ci/default.nix                    | 2 ++
 3 files changed, 3 insertions(+), 8 deletions(-)
 delete mode 100755 .github/workflows/lint-actions.sh

diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
index e4b32aa4aeaf..8cc523d1bef3 100644
--- a/.github/workflows/eval.yml
+++ b/.github/workflows/eval.yml
@@ -196,7 +196,7 @@ jobs:
           # Use the target branch to get accurate maintainer info
           nix-build target/ci -A eval.compare \
             --arg beforeResultDir ./targetResult \
-            --arg afterResultDir $(realpath prResult) \
+            --arg afterResultDir "$(realpath prResult)" \
             --arg touchedFilesJson ./touched-files.json \
             -o comparison
 
diff --git a/.github/workflows/lint-actions.sh b/.github/workflows/lint-actions.sh
deleted file mode 100755
index 43d6e801caf6..000000000000
--- a/.github/workflows/lint-actions.sh
+++ /dev/null
@@ -1,7 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p bash actionlint shellcheck -I nixpkgs=../..
-set -euo pipefail
-
-SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )"
-cd "$SCRIPT_DIR/../.."
-actionlint
diff --git a/ci/default.nix b/ci/default.nix
index fb082e5a5254..619580035392 100644
--- a/ci/default.nix
+++ b/ci/default.nix
@@ -44,6 +44,8 @@ let
         # By default it's info, which is too noisy since we have many unmatched files
         settings.on-unmatched = "debug";
 
+        programs.actionlint.enable = true;
+
         programs.keep-sorted.enable = true;
 
         # This uses nixfmt-rfc-style underneath,
