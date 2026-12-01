From: "zendo" <linzway@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] standardnotes: fix updateScript
Date: Tue, 01 Dec 2026 14:28:06 +0000
Message-ID: <596127.patch.c42b1fd8b3ab@nixpkgs.nixlore.dev>
In-Reply-To: <596127@nixpkgs.nixlore.dev>
References: <596127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596127/commits/c42b1fd8b3abaf22e86e2f6e8ec5e3f2565fdc64
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi coding agent (deepseek-v4.1-flash)
---
 pkgs/by-name/st/standardnotes/update.nix | 23 ++++++++++++++++++++---
 1 file changed, 20 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/standardnotes/update.nix b/pkgs/by-name/st/standardnotes/update.nix
index abd69308c55f..a80bc9f4f275 100644
--- a/pkgs/by-name/st/standardnotes/update.nix
+++ b/pkgs/by-name/st/standardnotes/update.nix
@@ -27,17 +27,34 @@ writeScript "update-standardnotes" ''
   set -x
 
   tmpDir=$(mktemp -d)
-  srcJson=pkgs/applications/editors/standardnotes/src.json
+  srcJson=pkgs/by-name/st/standardnotes/src.json
   jsonPath="$tmpDir"/latest
 
   oldVersion=$(jq -r .version < "$srcJson")
 
-  curl https://api.github.com/repos/standardnotes/app/releases/latest > "$jsonPath"
+  set +x
+  auth=()
+  if [[ -n "''${GITHUB_TOKEN:-}" ]]; then
+    auth=(-H "Authorization: Bearer $GITHUB_TOKEN")
+  fi
+  curl --fail --silent --show-error "''${auth[@]}" \
+    "https://api.github.com/repos/standardnotes/app/releases?per_page=100" \
+    | jq --arg prefix "@standardnotes/desktop@" '
+        [
+          .[]
+          | select(.draft == false)
+          | select(.tag_name | startswith($prefix))
+          | select([ .assets[].name ] | any(endswith("-linux-amd64.deb")))
+        ]
+        | sort_by(.tag_name | ltrimstr($prefix) | split(".") | map(tonumber? // 0))
+        | last // {}
+      ' > "$jsonPath"
+  set -x
 
   tagName=$(jq -r .tag_name < "$jsonPath")
 
   if [[ ! "$tagName" =~ "desktop" ]]; then
-    echo "latest release '$tagName' not a desktop release"
+    echo "no desktop release found in the release list (got tag '$tagName')"
     exit 1
   fi
 
