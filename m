From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] treewide: use nodejs.include for Node.js headers
Date: Wed, 14 Aug 2024 16:41:02 +0000
Message-ID: <334662.patch.db8379c2e612@nixpkgs.nixlore.dev>
In-Reply-To: <334662@nixpkgs.nixlore.dev>
References: <334662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334662/commits/db8379c2e612f1f59296c32863e5a42209d2da06
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/element/seshat/default.nix         | 2 +-
 pkgs/by-name/de/devcontainer/package.nix                  | 2 +-
 pkgs/by-name/mi/misskey/package.nix                       | 2 +-
 pkgs/by-name/re/renovate/package.nix                      | 4 ++--
 pkgs/development/node-packages/overrides.nix              | 2 +-
 pkgs/development/tools/redisinsight/default.nix           | 4 ++--
 pkgs/servers/akkoma/admin-fe/default.nix                  | 4 ++--
 pkgs/servers/code-server/default.nix                      | 4 ++--
 pkgs/servers/jellyseerr/default.nix                       | 8 ++++----
 pkgs/servers/monitoring/grafana/default.nix               | 4 ++--
 pkgs/servers/openvscode-server/default.nix                | 4 ++--
 pkgs/servers/web-apps/hedgedoc/default.nix                | 4 ++--
 pkgs/tools/misc/sharedown/default.nix                     | 4 ++--
 13 files changed, 24 insertions(+), 24 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/element/seshat/default.nix b/pkgs/applications/networking/instant-messengers/element/seshat/default.nix
index c1c9a57d4356..2f7bf1c6272e 100644
--- a/pkgs/applications/networking/instant-messengers/element/seshat/default.nix
+++ b/pkgs/applications/networking/instant-messengers/element/seshat/default.nix
@@ -19,7 +19,7 @@ in rustPlatform.buildRustPackage rec {
   nativeBuildInputs = [ nodejs python3 yarn fixup-yarn-lock ];
   buildInputs = [ sqlcipher ] ++ lib.optional stdenv.isDarwin CoreServices;
 
-  npm_config_nodedir = nodejs;
+  env.npm_config_nodedir = lib.getInclude nodejs;
 
   yarnOfflineCache = fetchYarnDeps {
     yarnLock = src + "/seshat-node/yarn.lock";
diff --git a/pkgs/by-name/de/devcontainer/package.nix b/pkgs/by-name/de/devcontainer/package.nix
index 58dff97c8bee..7fa252969b1b 100644
--- a/pkgs/by-name/de/devcontainer/package.nix
+++ b/pkgs/by-name/de/devcontainer/package.nix
@@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
     fixup-yarn-lock yarn.lock
 
     # set nodedir to prevent node-gyp from downloading headers
-    export npm_config_nodedir=${nodejs}
+    export npm_config_nodedir=${lib.getInclude nodejs}
 
     yarn --offline --frozen-lockfile
     yarn --offline --frozen-lockfile compile-prod
diff --git a/pkgs/by-name/mi/misskey/package.nix b/pkgs/by-name/mi/misskey/package.nix
index 1c364e7c3a5f..5277ac78c2d6 100644
--- a/pkgs/by-name/mi/misskey/package.nix
+++ b/pkgs/by-name/mi/misskey/package.nix
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     )
 
     # https://github.com/NixOS/nixpkgs/pull/296697/files#r1617595593
-    export npm_config_nodedir=${nodejs}
+    export npm_config_nodedir=${lib.getInclude nodejs}
     (
       cd node_modules/.pnpm/node_modules/re2
       pnpm run rebuild
diff --git a/pkgs/by-name/re/renovate/package.nix b/pkgs/by-name/re/renovate/package.nix
index cbb9dbed6b56..4490f07e40d1 100644
--- a/pkgs/by-name/re/renovate/package.nix
+++ b/pkgs/by-name/re/renovate/package.nix
@@ -63,8 +63,8 @@ stdenv'.mkDerivation (finalAttrs: {
 
       mkdir -p $HOME/.node-gyp/${nodejs.version}
       echo 9 > $HOME/.node-gyp/${nodejs.version}/installVersion
-      ln -sfv ${nodejs}/include $HOME/.node-gyp/${nodejs.version}
-      export npm_config_nodedir=${nodejs}
+      ln -sfv ${lib.getInclude nodejs}/include $HOME/.node-gyp/${nodejs.version}
+      export npm_config_nodedir=${lib.getInclude nodejs}
       npm run rebuild
 
       popd
diff --git a/pkgs/development/node-packages/overrides.nix b/pkgs/development/node-packages/overrides.nix
index 82f19774f06c..9863b099e2db 100644
--- a/pkgs/development/node-packages/overrides.nix
+++ b/pkgs/development/node-packages/overrides.nix
@@ -174,7 +174,7 @@ final: prev: {
     # This is important when build nodejs packages in sandbox.
     postInstall = ''
       wrapProgram "$out/bin/node-gyp" \
-        --set npm_config_nodedir ${nodejs}
+        --set npm_config_nodedir ${lib.getInclude nodejs}
     '';
   };
 
diff --git a/pkgs/development/tools/redisinsight/default.nix b/pkgs/development/tools/redisinsight/default.nix
index 4395bc7a040e..bd2038380fb0 100644
--- a/pkgs/development/tools/redisinsight/default.nix
+++ b/pkgs/development/tools/redisinsight/default.nix
@@ -87,8 +87,8 @@ stdenv.mkDerivation (finalAttrs: {
 
     mkdir -p "$HOME/.node-gyp/${nodejs.version}"
     echo 9 >"$HOME/.node-gyp/${nodejs.version}/installVersion"
-    ln -sfv "${nodejs}/include" "$HOME/.node-gyp/${nodejs.version}"
-    export npm_config_nodedir=${nodejs}
+    ln -sfv "${lib.getInclude nodejs}/include" "$HOME/.node-gyp/${nodejs.version}"
+    export npm_config_nodedir=${lib.getInclude nodejs}
 
     # Build the sqlite3 package.
     pushd redisinsight
diff --git a/pkgs/servers/akkoma/admin-fe/default.nix b/pkgs/servers/akkoma/admin-fe/default.nix
index 556525675658..ad8ff0d8f1e5 100644
--- a/pkgs/servers/akkoma/admin-fe/default.nix
+++ b/pkgs/servers/akkoma/admin-fe/default.nix
@@ -48,8 +48,8 @@ stdenv.mkDerivation rec {
 
     mkdir -p "$HOME/.node-gyp/${nodejs.version}"
     echo 9 >"$HOME/.node-gyp/${nodejs.version}/installVersion"
-    ln -sfv "${nodejs}/include" "$HOME/.node-gyp/${nodejs.version}"
-    export npm_config_nodedir=${nodejs}
+    ln -sfv "${lib.getInclude nodejs}/include" "$HOME/.node-gyp/${nodejs.version}"
+    export npm_config_nodedir=${lib.getInclude nodejs}
 
     runHook postConfigure
   '';
diff --git a/pkgs/servers/code-server/default.nix b/pkgs/servers/code-server/default.nix
index 5fd0f7867dcd..396303e0a409 100644
--- a/pkgs/servers/code-server/default.nix
+++ b/pkgs/servers/code-server/default.nix
@@ -183,8 +183,8 @@ stdenv.mkDerivation (finalAttrs: {
     # taken from https://nixos.org/manual/nixpkgs/stable/#javascript-tool-specific
     mkdir -p $HOME/.node-gyp/${nodejs.version}
     echo 9 > $HOME/.node-gyp/${nodejs.version}/installVersion
-    ln -sfv ${nodejs}/include $HOME/.node-gyp/${nodejs.version}
-    export npm_config_nodedir=${nodejs}
+    ln -sfv ${lib.getInclude nodejs}/include $HOME/.node-gyp/${nodejs.version}
+    export npm_config_nodedir=${lib.getInclude nodejs}
 
     # use updated node-gyp. fixes the following error on Darwin:
     # PermissionError: [Errno 1] Operation not permitted: '/usr/sbin/pkgutil'
diff --git a/pkgs/servers/jellyseerr/default.nix b/pkgs/servers/jellyseerr/default.nix
index 42f258da608a..dbf5d9e8f1c9 100644
--- a/pkgs/servers/jellyseerr/default.nix
+++ b/pkgs/servers/jellyseerr/default.nix
@@ -41,8 +41,8 @@ mkYarnPackage rec {
       sqlite
     ];
     postInstall = ''
-      export CPPFLAGS="-I${nodejs}/include/node"
-      node-pre-gyp install --prefer-offline --build-from-source --nodedir=${nodejs}/include/node --sqlite=${sqlite.dev}
+      export CPPFLAGS="-I${lib.getInclude nodejs}/include/node"
+      node-pre-gyp install --prefer-offline --build-from-source --nodedir=${lib.getInclude nodejs}/include/node --sqlite=${sqlite.dev}
       rm -r build-tmp-napi-v6
     '';
   };
@@ -53,8 +53,8 @@ mkYarnPackage rec {
       python3
     ];
     postInstall = ''
-      export CPPFLAGS="-I${nodejs}/include/node"
-      node-pre-gyp install --prefer-offline --build-from-source --nodedir=${nodejs}/include/node
+      export CPPFLAGS="-I${lib.getInclude nodejs}/include/node"
+      node-pre-gyp install --prefer-offline --build-from-source --nodedir=${lib.getInclude nodejs}/include/node
     '';
   };
 
diff --git a/pkgs/servers/monitoring/grafana/default.nix b/pkgs/servers/monitoring/grafana/default.nix
index a26d3418e075..cc9bdc01e98b 100644
--- a/pkgs/servers/monitoring/grafana/default.nix
+++ b/pkgs/servers/monitoring/grafana/default.nix
@@ -82,8 +82,8 @@ buildGoModule rec {
     # (see https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/javascript.section.md#pitfalls-javascript-yarn2nix-pitfalls)
     mkdir -p $HOME/.node-gyp/${nodejs.version}
     echo 9 > $HOME/.node-gyp/${nodejs.version}/installVersion
-    ln -sfv ${nodejs}/include $HOME/.node-gyp/${nodejs.version}
-    export npm_config_nodedir=${nodejs}
+    ln -sfv ${lib.getInclude nodejs}/include $HOME/.node-gyp/${nodejs.version}
+    export npm_config_nodedir=${lib.getInclude nodejs}
 
     yarn config set enableTelemetry 0
     yarn config set cacheFolder $offlineCache
diff --git a/pkgs/servers/openvscode-server/default.nix b/pkgs/servers/openvscode-server/default.nix
index bc1e7a3f5e18..b85801aae0c7 100644
--- a/pkgs/servers/openvscode-server/default.nix
+++ b/pkgs/servers/openvscode-server/default.nix
@@ -149,8 +149,8 @@ stdenv.mkDerivation (finalAttrs: {
     # taken from https://nixos.org/manual/nixpkgs/stable/#javascript-tool-specific
     mkdir -p $HOME/.node-gyp/${nodejs.version}
     echo 9 > $HOME/.node-gyp/${nodejs.version}/installVersion
-    ln -sfv ${nodejs}/include $HOME/.node-gyp/${nodejs.version}
-    export npm_config_nodedir=${nodejs}
+    ln -sfv ${lib.getInclude nodejs}/include $HOME/.node-gyp/${nodejs.version}
+    export npm_config_nodedir=${lib.getInclude nodejs}
 
     # use updated node-gyp. fixes the following error on Darwin:
     # PermissionError: [Errno 1] Operation not permitted: '/usr/sbin/pkgutil'
diff --git a/pkgs/servers/web-apps/hedgedoc/default.nix b/pkgs/servers/web-apps/hedgedoc/default.nix
index e079ac81b30f..34088dc403cc 100644
--- a/pkgs/servers/web-apps/hedgedoc/default.nix
+++ b/pkgs/servers/web-apps/hedgedoc/default.nix
@@ -72,8 +72,8 @@ in stdenv.mkDerivation {
     yarn --immutable-cache || :
 
     # Ensure we don't download any node things
-    sed -i 's:--fallback-to-build:--build-from-source --nodedir=${nodejs}/include/node:g' node_modules/sqlite3/package.json
-    export CPPFLAGS="-I${nodejs}/include/node"
+    sed -i 's:--fallback-to-build:--build-from-source --nodedir=${lib.getInclude nodejs}/include/node:g' node_modules/sqlite3/package.json
+    export CPPFLAGS="-I${lib.getInclude nodejs}/include/node"
 
     # Perform the actual install
     yarn --immutable-cache
diff --git a/pkgs/tools/misc/sharedown/default.nix b/pkgs/tools/misc/sharedown/default.nix
index c3e87328c1fb..cac8548d682d 100644
--- a/pkgs/tools/misc/sharedown/default.nix
+++ b/pkgs/tools/misc/sharedown/default.nix
@@ -80,8 +80,8 @@ stdenvNoCC.mkDerivation rec {
         preBuild = ''
           mkdir -p $HOME/.node-gyp/${nodejs.version}
           echo 9 > $HOME/.node-gyp/${nodejs.version}/installVersion
-          ln -sfv ${nodejs}/include $HOME/.node-gyp/${nodejs.version}
-          export npm_config_nodedir=${nodejs}
+          ln -sfv ${lib.getInclude nodejs}/include $HOME/.node-gyp/${nodejs.version}
+          export npm_config_nodedir=${lib.getInclude nodejs}
         '';
 
         packageJSON = "${src}/package.json";
