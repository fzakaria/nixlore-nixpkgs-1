From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] ci/request-reviews: Fix code owner requests for filenames with spaces
Date: Tue, 14 Jan 2025 05:38:12 +0000
Message-ID: <373641.patch.01dcbcedda41@nixpkgs.nixlore.dev>
In-Reply-To: <373641@nixpkgs.nixlore.dev>
References: <373641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373641/commits/01dcbcedda41d592e1c30dc6b82c079c5f20e9d2
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Discovered in https://github.com/NixOS/nixpkgs/pull/368656#issuecomment-2564266513

(cherry picked from commit 33257a9d7c400cef3ba7f0ee0b9b27ea30c31aae)
---
 ci/request-reviews/get-code-owners.sh | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/ci/request-reviews/get-code-owners.sh b/ci/request-reviews/get-code-owners.sh
index f447e2a7e597..13a377429b92 100755
--- a/ci/request-reviews/get-code-owners.sh
+++ b/ci/request-reviews/get-code-owners.sh
@@ -36,7 +36,8 @@ declare -A users=()
 for file in "${touchedFiles[@]}"; do
     result=$(codeowners --file "$tmp"/codeowners "$file")
 
-    read -r file owners <<< "$result"
+    # Remove the file prefix and trim the surrounding spaces
+    read -r owners <<< "${result#"$file"}"
     if [[ "$owners" == "(unowned)" ]]; then
         log "File $file is unowned"
         continue
