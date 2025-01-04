From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] ci/request-reviews: use generic wording instead of "code owner"
Date: Sat, 04 Jan 2025 13:51:51 +0000
Message-ID: <370857.patch.ffb0ace1e759@nixpkgs.nixlore.dev>
In-Reply-To: <370857@nixpkgs.nixlore.dev>
References: <370857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370857/commits/ffb0ace1e759bd2b3ff6a6a6680b3cc1c52cd517
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is now re-used for both code owners and maintainers.
---
 ci/request-reviews/process-reviewers.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/ci/request-reviews/process-reviewers.sh b/ci/request-reviews/process-reviewers.sh
index de969c5c9e4f..4ca5b8ace7aa 100755
--- a/ci/request-reviews/process-reviewers.sh
+++ b/ci/request-reviews/process-reviewers.sh
@@ -42,7 +42,7 @@ gh api \
 # And we don't want to rerequest reviews from people who already reviewed
 while read -r user; do
     if [[ -v users[${user,,}] ]]; then
-        log "User $user is a code owner but has already left a review, ignoring"
+        log "User $user is a potential reviewer, but has already left a review, ignoring"
         unset 'users[${user,,}]'
     fi
 done < "$tmp/already-reviewed-by"
