From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci: increase limit of PR reviewers and assign first few if too many
Date: Fri, 04 Jul 2025 10:51:20 +0000
Message-ID: <422380.patch.cfdeea858cd7@nixpkgs.nixlore.dev>
In-Reply-To: <422380@nixpkgs.nixlore.dev>
References: <422380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422380/commits/cfdeea858cd76eac928934f7a340282caac676cf
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, if too many PR reviewers are detected, then none of them are
assigned. This can easily happen if two mid-size teams are maintaining a
single package.

This change is increasing the limit of reviewers to 15, which looks to
work with GiHub, and in case it is still not enough it will assign first
15 people as reviewers instead of doing nothing.
---
 ci/request-reviews/request-reviewers.sh | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/ci/request-reviews/request-reviewers.sh b/ci/request-reviews/request-reviewers.sh
index 1c105e385d28..c769cba442ff 100755
--- a/ci/request-reviews/request-reviewers.sh
+++ b/ci/request-reviews/request-reviewers.sh
@@ -68,12 +68,11 @@ for user in "${!users[@]}"; do
     fi
 done
 
-if [[ "${#users[@]}" -gt 10 ]]; then
-    log "Too many reviewers (${!users[*]}), skipping review requests"
-    exit 0
+if [[ "${#users[@]}" -gt 15 ]]; then
+    log "Too many reviewers (${!users[*]}), will assign only first 15 for review"
 fi
 
-for user in "${!users[@]}"; do
+for user in "${!users[@]:0:15}"; do
     log "Requesting review from: $user"
 
     if ! response=$(jq -n --arg user "$user" '{ reviewers: [ $user ] }' | \
