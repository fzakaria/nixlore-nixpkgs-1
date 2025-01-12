From: "Isaac Shapira" <fresheyeball@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildNpmPackage: avoid using npm config
Date: Sun, 12 Jan 2025 15:22:58 +0000
Message-ID: <373220.patch.117929b9ccfc@nixpkgs.nixlore.dev>
In-Reply-To: <373220@nixpkgs.nixlore.dev>
References: <373220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373220/commits/117929b9ccfc42c338e5ecfa00ec980a27611549
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node/build-npm-package/hooks/npm-config-hook.sh       | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh b/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh
index 486b0c2f8372..6a301e715ef8 100644
--- a/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh
+++ b/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh
@@ -81,9 +81,11 @@ npmConfigHook() {
         cachePath="$TMPDIR/cache"
     fi
 
-    npm config set cache "$cachePath"
-    npm config set offline true
-    npm config set progress false
+    echo "Setting npm_config_cache to $cachePath"
+    # do not use npm config to avoid modifying .npmrc
+    export npm_config_cache="$cachePath"
+    export npm_config_offline="true"
+    export npm_config_progress="false"
 
     echo "Installing dependencies"
 
