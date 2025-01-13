From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ci/request-reviews: rename file to path
Date: Mon, 13 Jan 2025 19:19:46 +0000
Message-ID: <373527.patch.1a6abb19cc2d@nixpkgs.nixlore.dev>
In-Reply-To: <373527@nixpkgs.nixlore.dev>
References: <373527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373527/commits/1a6abb19cc2d25649cb7dfc887d3da5032ad51e7
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that we're traversing parent paths as well.
---
 ci/request-reviews/get-code-owners.sh | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/ci/request-reviews/get-code-owners.sh b/ci/request-reviews/get-code-owners.sh
index 5e177c2491ea..5db8a3ea5f5d 100755
--- a/ci/request-reviews/get-code-owners.sh
+++ b/ci/request-reviews/get-code-owners.sh
@@ -35,14 +35,14 @@ declare -A users=()
 
 for path in "${touchedFiles[@]}"; do
     while true; do
-        result="$(grep -oP "(?<=^|/)\Q$file\E\s.*$" "$tmp"/codeowners || echo "$file (unowned)")"
+        result="$(grep -oP "(?<=^|/)\Q$path\E\s.*$" "$tmp"/codeowners || echo "$path (unowned)")"
 
-        # Remove the file prefix and trim the surrounding spaces
-        read -r owners <<< "${result#"$file"}"
+        # Remove the path prefix and trim the surrounding spaces
+        read -r owners <<< "${result#"$path"}"
         if [[ "$owners" == "(unowned)" ]]; then
-            log "File $file is unowned"
+            log "Path $path is unowned"
         else
-            log "File $file is owned by $owners"
+            log "Path $path is owned by $owners"
 
             # Split up multiple owners, separated by arbitrary amounts of spaces
             IFS=" " read -r -a entries <<< "$owners"
@@ -51,7 +51,7 @@ for path in "${touchedFiles[@]}"; do
                 # GitHub technically also supports Emails as code owners,
                 # but we can't easily support that, so let's not
                 if [[ ! "$entry" =~ @(.*) ]]; then
-                    warn -e "\e[33mCodeowner \"$entry\" for file $file is not valid: Must start with \"@\"\e[0m" >&2
+                    echo -e "\e[33mCodeowner \"$entry\" for path $path is not valid: Must start with \"@\"\e[0m" >&2
                     # Don't fail, because the PR for which this script runs can't fix it,
                     # it has to be fixed in the base branch
                     continue
@@ -94,8 +94,8 @@ for path in "${touchedFiles[@]}"; do
         fi
 
         # Check all parent paths, too.
-        file="$(dirname "$file")"
-        if [[ "$file" == "." ]]; then
+        path="$(dirname "$path")"
+        if [[ "$path" == "." ]]; then
             break
         fi
     done
