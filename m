From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yarnConfigHook: apply as a postConfigure hook
Date: Thu, 29 Aug 2024 03:31:21 +0000
Message-ID: <338093.patch.278e1bfb893a@nixpkgs.nixlore.dev>
In-Reply-To: <338093@nixpkgs.nixlore.dev>
References: <338093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338093/commits/278e1bfb893a6d978d990c28678ebf06b87508c4
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This follows in this example of npmConfigHook and allows for using this
hook alongside others that may override configurePhase
---
 pkgs/build-support/node/fetch-yarn-deps/yarn-config-hook.sh | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/node/fetch-yarn-deps/yarn-config-hook.sh b/pkgs/build-support/node/fetch-yarn-deps/yarn-config-hook.sh
index d11229aafc71..7d8c70d27008 100644
--- a/pkgs/build-support/node/fetch-yarn-deps/yarn-config-hook.sh
+++ b/pkgs/build-support/node/fetch-yarn-deps/yarn-config-hook.sh
@@ -1,5 +1,4 @@
 yarnConfigHook(){
-    runHook preConfigure
     echo "Executing yarnConfigHook"
 
     # Use a constant HOME directory
@@ -29,9 +28,8 @@ yarnConfigHook(){
     patchShebangs node_modules
 
     echo "finished yarnConfigHook"
-    runHook postConfigure
 }
 
-if [[ -z "${dontYarnInstallDeps-}" && -z "${configurePhase-}" ]]; then
-    configurePhase=yarnConfigHook
+if [[ -z "${dontYarnInstallDeps-}" ]]; then
+    postConfigureHooks+=(yarnConfigHook)
 fi
