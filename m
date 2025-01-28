From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] ci/request-reviews: Don't fail when there's too many reviewers
Date: Tue, 28 Jan 2025 17:05:31 +0000
Message-ID: <377592.patch.8e1bf76e407f@nixpkgs.nixlore.dev>
In-Reply-To: <377592@nixpkgs.nixlore.dev>
References: <377592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377592/commits/8e1bf76e407f76eafaa8d05ca9922f66217e4436
X-GitHub-Login: Rua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's better than getting failed CI and emails: https://github.com/NixOS/nixpkgs/pull/371528#issuecomment-2573926369

And fix a shellcheck lint

(cherry picked from commit 06ee6116190af961b278f3830352ced4971e1a41)
---
 ci/request-reviews/request-reviewers.sh | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/ci/request-reviews/request-reviewers.sh b/ci/request-reviews/request-reviewers.sh
index ee5664f04cbb..1c105e385d28 100755
--- a/ci/request-reviews/request-reviewers.sh
+++ b/ci/request-reviews/request-reviewers.sh
@@ -69,8 +69,8 @@ for user in "${!users[@]}"; do
 done
 
 if [[ "${#users[@]}" -gt 10 ]]; then
-    log "Too many reviewers (${!users[@]}), skipping review requests"
-    exit 1
+    log "Too many reviewers (${!users[*]}), skipping review requests"
+    exit 0
 fi
 
 for user in "${!users[@]}"; do
