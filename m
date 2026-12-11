From: "azahi" <azat@bahawi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] werf-bin: fix update script
Date: Fri, 11 Dec 2026 19:54:56 +0000
Message-ID: <600985.patch.f5977d43ef00@nixpkgs.nixlore.dev>
In-Reply-To: <600985@nixpkgs.nixlore.dev>
References: <600985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600985/commits/f5977d43ef008e009752484ca789e3137fdde808
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/werf-bin/update.sh | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/we/werf-bin/update.sh b/pkgs/by-name/we/werf-bin/update.sh
index 952ddae245c6..3e249a1d508c 100755
--- a/pkgs/by-name/we/werf-bin/update.sh
+++ b/pkgs/by-name/we/werf-bin/update.sh
@@ -6,11 +6,15 @@ set -xeuo pipefail
 basedir="$(dirname "$0")/../../../.."
 
 latest_version="$(
-  gh release --repo 'werf/werf' list \
+  gh release list \
+    --repo 'werf/werf' \
     --exclude-pre-releases \
-    --limit 1 \
+    --limit 100 \
     --json tagName \
-    --jq '.[].tagName | ltrimstr("v")'
+    --jq '.[].tagName' |
+    grep -E '^v3\.[0-9]+\.[0-9]+$' |
+    head -n 1 |
+    sed 's/^v//'
 )"
 current_version="$(
   nix-instantiate \
