From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci(Check cherry-picks): gracefully fail when original commit hash cannot be identified
Date: Wed, 10 Apr 2024 20:01:25 +0000
Message-ID: <303192.patch.eee494bc1b30@nixpkgs.nixlore.dev>
In-Reply-To: <303192@nixpkgs.nixlore.dev>
References: <303192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303192/commits/eee494bc1b3013056cd156a16390a375015c1847
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/check-cherry-picks.sh | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/maintainers/scripts/check-cherry-picks.sh b/maintainers/scripts/check-cherry-picks.sh
index 082c33fe088a..6a80a06eb63f 100755
--- a/maintainers/scripts/check-cherry-picks.sh
+++ b/maintainers/scripts/check-cherry-picks.sh
@@ -23,10 +23,10 @@ while read new_commit_sha ; do
   original_commit_sha=$(
     git rev-list --max-count=1 --format=format:%B "$new_commit_sha" \
     | grep -Ei -m1 "cherry.*[0-9a-f]{40}" \
-    | grep -Eoi -m1 '[0-9a-f]{40}'
+    | grep -Eoi -m1 '[0-9a-f]{40}' || true
   )
-  if [ "$?" != "0" ] ; then
-    echo "  ? Couldn't locate original commit hash in message"
+  if [ -z "$original_commit_sha" ] ; then
+    echo "  ? Couldn't locate original commit hash in message, maybe \`git cherry-pick -x ...\` was not used?"
     [ "$GITHUB_ACTIONS" = 'true' ] && echo ::endgroup::
     continue
   fi
@@ -85,7 +85,7 @@ while read new_commit_sha ; do
   problem=1
 done <<< "$(
   git rev-list \
-    -E -i --grep="cherry.*[0-9a-f]{40}" --reverse \
+    -E -i --reverse \
     "$1..$2"
 )"
 
