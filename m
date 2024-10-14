From: "js6pak" <me@6pak.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] common-updater-scripts: update url only when it changed
Date: Mon, 14 Oct 2024 02:04:08 +0000
Message-ID: <348402.patch.3128ed1dc93e@nixpkgs.nixlore.dev>
In-Reply-To: <348402@nixpkgs.nixlore.dev>
References: <348402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348402/commits/3128ed1dc93e18cc6f3b2235093a655622d97fdd
X-GitHub-Login: js6pak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This mimics the `"$oldVersion" != "$newVersion"` check which is necessary when you use `--ignore-same-version` and url didn't change.

# Conflicts:
#	pkgs/common-updater/scripts/update-source-version

# Conflicts:
#	pkgs/common-updater/scripts/update-source-version
---
 .../common-updater/scripts/update-source-version | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/common-updater/scripts/update-source-version b/pkgs/common-updater/scripts/update-source-version
index a4eb31550f91..720f5dc8a95d 100755
--- a/pkgs/common-updater/scripts/update-source-version
+++ b/pkgs/common-updater/scripts/update-source-version
@@ -229,13 +229,15 @@ if [[ -n "$newUrl" ]]; then
         die "Couldn't evaluate source url from '$attr.$sourceKey'!"
     fi
 
-    # Escape regex metacharacter that may appear in URLs
-    oldUrlEscaped=$(echo "$oldUrl" | sed -e 's|[*.^$[\|]|\\&|g')
-    newUrlEscaped=$(echo "$newUrl" | sed -e 's|[&\|]|\\&|g')
-
-    sed -i.cmp "$nixFile" -e "s|\"$oldUrlEscaped\"|\"$newUrlEscaped\"|"
-    if cmp -s "$nixFile" "$nixFile.cmp"; then
-        die "Failed to replace source URL '$oldUrl' to '$newUrl' in '$attr'!"
+    if [[ "$oldUrl" != "$newUrl" ]]; then
+      # Escape regex metacharacter that may appear in URLs
+      oldUrlEscaped=$(echo "$oldUrl" | sed -e 's|[*.^$[\|]|\\&|g')
+      newUrlEscaped=$(echo "$newUrl" | sed -e 's|[&\|]|\\&|g')
+
+      sed -i.cmp "$nixFile" -e "s|\"$oldUrlEscaped\"|\"$newUrlEscaped\"|"
+      if cmp -s "$nixFile" "$nixFile.cmp"; then
+          die "Failed to replace source URL '$oldUrl' to '$newUrl' in '$attr'!"
+      fi
     fi
 fi
 
