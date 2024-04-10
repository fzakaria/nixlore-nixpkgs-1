From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] check-cherry-picks.sh maintainer script: fix handling of cherry-pick-less branches
Date: Wed, 10 Apr 2024 21:58:28 +0000
Message-ID: <303229.patch.baccdf7b691a@nixpkgs.nixlore.dev>
In-Reply-To: <303229@nixpkgs.nixlore.dev>
References: <303229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303229/commits/baccdf7b691a0c653e72b7e095896ea271825927
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b612366abc32edc61e86d0fcc0f4a08cabcf5212)
---
 maintainers/scripts/check-cherry-picks.sh | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/maintainers/scripts/check-cherry-picks.sh b/maintainers/scripts/check-cherry-picks.sh
index 082c33fe088a..6253b97f38d2 100755
--- a/maintainers/scripts/check-cherry-picks.sh
+++ b/maintainers/scripts/check-cherry-picks.sh
@@ -12,6 +12,9 @@ PICKABLE_BRANCHES=${PICKABLE_BRANCHES:-master staging release-??.?? staging-??.?
 problem=0
 
 while read new_commit_sha ; do
+  if [ -z "$new_commit_sha" ] ; then
+    continue  # skip empty lines
+  fi
   if [ "$GITHUB_ACTIONS" = 'true' ] ; then
     echo "::group::Commit $new_commit_sha"
   else
