From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/request-reviews: limit to 10 maintainer review requests
Date: Sun, 05 Jan 2025 12:32:21 +0000
Message-ID: <371115.patch.240c82b60e31@nixpkgs.nixlore.dev>
In-Reply-To: <371115@nixpkgs.nixlore.dev>
References: <371115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371115/commits/240c82b60e3188ae9580ece1d58b4fc8f6eab977
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This mirrors ofborg for now.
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
 
