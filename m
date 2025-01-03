From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/19] ci/request-reviews: limit to 10 maintainer review requests
Date: Fri, 03 Jan 2025 20:31:05 +0000
Message-ID: <370709.patch.982e96f5d065@nixpkgs.nixlore.dev>
In-Reply-To: <370709@nixpkgs.nixlore.dev>
References: <370709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370709/commits/982e96f5d0658c953e918ff0c11f944d865826ec
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This mirrors ofborg for now.

(cherry picked from commit 240c82b60e3188ae9580ece1d58b4fc8f6eab977)
---
 ci/request-reviews/request-reviewers.sh | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/ci/request-reviews/request-reviewers.sh b/ci/request-reviews/request-reviewers.sh
index 7bb4d110fe1b..ee5664f04cbb 100755
--- a/ci/request-reviews/request-reviewers.sh
+++ b/ci/request-reviews/request-reviewers.sh
@@ -68,6 +68,11 @@ for user in "${!users[@]}"; do
     fi
 done
 
+if [[ "${#users[@]}" -gt 10 ]]; then
+    log "Too many reviewers (${!users[@]}), skipping review requests"
+    exit 1
+fi
+
 for user in "${!users[@]}"; do
     log "Requesting review from: $user"
 
