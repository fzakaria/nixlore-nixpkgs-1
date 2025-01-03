From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/19] ci/request-reviews: lowercase handles consistently
Date: Fri, 03 Jan 2025 20:30:59 +0000
Message-ID: <370709.patch.58e9df736319@nixpkgs.nixlore.dev>
In-Reply-To: <370709@nixpkgs.nixlore.dev>
References: <370709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370709/commits/58e9df736319ac1c4ccaf660b65d288ecfed4809
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This script assumed to get lowercased input before, but with the
addition of pinging maintainers that's not necessarily true anymore.

Since the checks for prAuthor and already-reviewed-by already lowercase,
make sure to lowercase the handles in the users array, too.

(cherry picked from commit 213dbf17746f910121b609bcb1a7db35478236d2)
---
 ci/request-reviews/process-reviewers.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/ci/request-reviews/process-reviewers.sh b/ci/request-reviews/process-reviewers.sh
index 52c0dca0b559..de969c5c9e4f 100755
--- a/ci/request-reviews/process-reviewers.sh
+++ b/ci/request-reviews/process-reviewers.sh
@@ -24,7 +24,7 @@ trap 'rm -rf "$tmp"' exit
 
 declare -A users=()
 while read -r handle && [[ -n "$handle" ]]; do
-    users[$handle]=
+    users[${handle,,}]=
 done
 
 # Cannot request a review from the author
