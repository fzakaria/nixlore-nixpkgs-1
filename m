From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] ci/check-cherry-picks: remove unused condition
Date: Sun, 01 Jun 2025 07:42:28 +0000
Message-ID: <412856.patch.6388b8f4b57b@nixpkgs.nixlore.dev>
In-Reply-To: <412856@nixpkgs.nixlore.dev>
References: <412856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412856/commits/6388b8f4b57b93b822e6a812e40d13cdf44ea861
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The command substitution style we recently switched to strips trailing
newlines, so we don't need to check for empty lines anymore.

(cherry picked from commit 4c345b2fb4857b46b97c6ef89464f1be4d427c2b)
---
 ci/check-cherry-picks.sh | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/ci/check-cherry-picks.sh b/ci/check-cherry-picks.sh
index e7c9e289b22b..cc6c19a0ac43 100755
--- a/ci/check-cherry-picks.sh
+++ b/ci/check-cherry-picks.sh
@@ -20,9 +20,6 @@ remote="$(git remote -v | grep -i 'NixOS/nixpkgs' | head -n1 | cut -f1 || true)"
 commits="$(git rev-list --reverse "$1..$2")"
 
 while read -r new_commit_sha ; do
-  if [ -z "$new_commit_sha" ] ; then
-    continue  # skip empty lines
-  fi
   if [ "$GITHUB_ACTIONS" = 'true' ] ; then
     echo "::group::Commit $new_commit_sha"
   else
