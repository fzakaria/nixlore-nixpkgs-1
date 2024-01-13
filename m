From: "Isaac Shapira" <fresheyeball@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] use env vars in buildNpmPackage
Date: Sat, 13 Jan 2024 00:45:20 +0000
Message-ID: <280623.patch.933f6d6156b9@nixpkgs.nixlore.dev>
In-Reply-To: <280623@nixpkgs.nixlore.dev>
References: <280623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280623/commits/933f6d6156b934d226df28717579fa64bce40f29
X-GitHub-Login: Fresheyeball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node/build-npm-package/hooks/npm-config-hook.sh        | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh b/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh
index 486b0c2f8372..6b2866b1a0ff 100644
--- a/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh
+++ b/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh
@@ -81,9 +81,10 @@ npmConfigHook() {
         cachePath="$TMPDIR/cache"
     fi
 
-    npm config set cache "$cachePath"
-    npm config set offline true
-    npm config set progress false
+    echo "Setting npm_config_cache to $cachePath..."
+    export npm_config_cache="$cachePath"
+    export npm_config_offline="true"
+    export npm_config_progress="false"
 
     echo "Installing dependencies"
 
