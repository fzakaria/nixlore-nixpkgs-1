From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] ci/check-cherry-picks: set -u
Date: Sun, 01 Jun 2025 07:49:11 +0000
Message-ID: <412857.patch.5c98c6b08178@nixpkgs.nixlore.dev>
In-Reply-To: <412857@nixpkgs.nixlore.dev>
References: <412857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412857/commits/5c98c6b0817848e8ab7ad69c80fc0f54c13b1269
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 30600ac6d13c0533667edbec8f2bf9977cf1039e)
(cherry picked from commit fff9467433f23673d9142b2cf506bbd8c3eb3c4c)
---
 ci/check-cherry-picks.sh | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/ci/check-cherry-picks.sh b/ci/check-cherry-picks.sh
index cc6c19a0ac43..cd67c43d2822 100755
--- a/ci/check-cherry-picks.sh
+++ b/ci/check-cherry-picks.sh
@@ -1,7 +1,7 @@
 #!/usr/bin/env bash
 # Find alleged cherry-picks
 
-set -eo pipefail
+set -euo pipefail
 
 if [ $# != "2" ] ; then
   echo "usage: check-cherry-picks.sh base_rev head_rev"
@@ -20,7 +20,7 @@ remote="$(git remote -v | grep -i 'NixOS/nixpkgs' | head -n1 | cut -f1 || true)"
 commits="$(git rev-list --reverse "$1..$2")"
 
 while read -r new_commit_sha ; do
-  if [ "$GITHUB_ACTIONS" = 'true' ] ; then
+  if [ -v GITHUB_ACTIONS ] ; then
     echo "::group::Commit $new_commit_sha"
   else
     echo "================================================="
@@ -34,7 +34,7 @@ while read -r new_commit_sha ; do
     | grep -Eoi -m1 '[0-9a-f]{40}' || true
   )
   if [ -z "$original_commit_sha" ] ; then
-    if [ "$GITHUB_ACTIONS" = 'true' ] ; then
+    if [ -v GITHUB_ACTIONS ] ; then
       echo ::endgroup::
       echo -n "::error ::"
     else
@@ -72,7 +72,7 @@ while read -r new_commit_sha ; do
         '
 
         if $range_diff_common --no-color 2> /dev/null | grep -E '^ {4}[+-]{2}' > /dev/null ; then
-          if [ "$GITHUB_ACTIONS" = 'true' ] ; then
+          if [ -v GITHUB_ACTIONS ] ; then
             echo ::endgroup::
             echo -n "::warning ::"
           else
@@ -88,7 +88,7 @@ while read -r new_commit_sha ; do
         else
           echo "  ✔ $original_commit_sha highly similar to $new_commit_sha"
           $range_diff_common --color
-          [ "$GITHUB_ACTIONS" = 'true' ] && echo ::endgroup::
+          [ -v GITHUB_ACTIONS ] && echo ::endgroup::
         fi
 
         # move on to next commit
@@ -97,7 +97,7 @@ while read -r new_commit_sha ; do
     done <<< "$branches"
   done
 
-  if [ "$GITHUB_ACTIONS" = 'true' ] ; then
+  if [ -v GITHUB_ACTIONS ] ; then
     echo ::endgroup::
     echo -n "::error ::"
   else
