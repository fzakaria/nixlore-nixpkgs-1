From: "Ben Matthies" <matthiesbe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] build-npm-package, import-npm-lock: fix hooks with node-gyp
Date: Sun, 09 Mar 2025 09:32:39 +0000
Message-ID: <388403.patch.e3b5d1eda487@nixpkgs.nixlore.dev>
In-Reply-To: <388403@nixpkgs.nixlore.dev>
References: <388403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388403/commits/e3b5d1eda487ca878f2c972f42723ed27190d180
X-GitHub-Login: Wunst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

node-gyp build requires NIX_NODEJS_BUILDNPMPACKAGE=1 to be set, so set
it in all hooks

Fixes: #385035
---
 .../node/build-npm-package/hooks/npm-build-hook.sh              | 2 ++
 .../node/build-npm-package/hooks/npm-install-hook.sh            | 2 ++
 .../node/import-npm-lock/hooks/link-node-modules-hook.sh        | 2 ++
 .../build-support/node/import-npm-lock/hooks/npm-config-hook.sh | 1 +
 4 files changed, 7 insertions(+)

diff --git a/pkgs/build-support/node/build-npm-package/hooks/npm-build-hook.sh b/pkgs/build-support/node/build-npm-package/hooks/npm-build-hook.sh
index c341f672363a..c78fd3c13253 100644
--- a/pkgs/build-support/node/build-npm-package/hooks/npm-build-hook.sh
+++ b/pkgs/build-support/node/build-npm-package/hooks/npm-build-hook.sh
@@ -5,6 +5,8 @@ npmBuildHook() {
 
     runHook preBuild
 
+    export NIX_NODEJS_BUILDNPMPACKAGE=1
+
     if [ -z "${npmBuildScript-}" ]; then
         echo
         echo "ERROR: no build script was specified"
diff --git a/pkgs/build-support/node/build-npm-package/hooks/npm-install-hook.sh b/pkgs/build-support/node/build-npm-package/hooks/npm-install-hook.sh
index d495caf2d048..500653f312d7 100644
--- a/pkgs/build-support/node/build-npm-package/hooks/npm-install-hook.sh
+++ b/pkgs/build-support/node/build-npm-package/hooks/npm-install-hook.sh
@@ -5,6 +5,8 @@ npmInstallHook() {
 
     runHook preInstall
 
+    export NIX_NODEJS_BUILDNPMPACKAGE=1
+
     local -r packageOut="$out/lib/node_modules/$(@jq@ --raw-output '.name' package.json)"
 
     # `npm pack` writes to cache so temporarily override it
diff --git a/pkgs/build-support/node/import-npm-lock/hooks/link-node-modules-hook.sh b/pkgs/build-support/node/import-npm-lock/hooks/link-node-modules-hook.sh
index f03ec073f2f6..e27f4817e94d 100644
--- a/pkgs/build-support/node/import-npm-lock/hooks/link-node-modules-hook.sh
+++ b/pkgs/build-support/node/import-npm-lock/hooks/link-node-modules-hook.sh
@@ -1,4 +1,6 @@
 linkNodeModulesHook() {
+    export NIX_NODEJS_BUILDNPMPACKAGE=1
+
     echo "Executing linkNodeModulesHook"
     runHook preShellHook
 
diff --git a/pkgs/build-support/node/import-npm-lock/hooks/npm-config-hook.sh b/pkgs/build-support/node/import-npm-lock/hooks/npm-config-hook.sh
index 35c3a2061d4b..189343b3e0f4 100644
--- a/pkgs/build-support/node/import-npm-lock/hooks/npm-config-hook.sh
+++ b/pkgs/build-support/node/import-npm-lock/hooks/npm-config-hook.sh
@@ -15,6 +15,7 @@ npmConfigHook() {
     echo "Configuring npm"
 
     export HOME="$TMPDIR"
+    export NIX_NODEJS_BUILDNPMPACKAGE=1
     export npm_config_nodedir="@nodeSrc@"
     export npm_config_node_gyp="@nodeGyp@"
     npm config set offline true
