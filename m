From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] yarn-berry.yarnBerryConfigHook: Add patchShebangs and separate rebuild step
Date: Fri, 25 Apr 2025 17:06:21 +0000
Message-ID: <401813.patch.1184732a2744@nixpkgs.nixlore.dev>
In-Reply-To: <401813@nixpkgs.nixlore.dev>
References: <401813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401813/commits/1184732a2744912849265e2f4084dfa642832e1c
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ya/yarn-berry/fetcher/yarn-berry-config-hook.sh      | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ya/yarn-berry/fetcher/yarn-berry-config-hook.sh b/pkgs/by-name/ya/yarn-berry/fetcher/yarn-berry-config-hook.sh
index 65c4e3e689ad..0fda1c6e1c1a 100644
--- a/pkgs/by-name/ya/yarn-berry/fetcher/yarn-berry-config-hook.sh
+++ b/pkgs/by-name/ya/yarn-berry/fetcher/yarn-berry-config-hook.sh
@@ -75,7 +75,14 @@ yarnBerryConfigHook() {
     export npm_config_nodedir="@nodeSrc@"
     export npm_config_node_gyp="@nodeGyp@"
 
-    YARN_IGNORE_PATH=1 @yarn_offline@ install --inline-builds
+    YARN_IGNORE_PATH=1 @yarn_offline@ install --mode=skip-build
+    if [[ -z "${dontYarnBerryPatchShebangs-}" ]]; then
+      echo "Running patchShebangs in between the Link and the Build step..."
+      patchShebangs node_modules
+    fi
+    if ! [[ "$YARN_ENABLE_SCRIPTS" == "0" || "$YARN_ENABLE_SCRIPTS" == "false" ]]; then
+      YARN_IGNORE_PATH=1 @yarn_offline@ install --inline-builds
+    fi
 
     echo "finished yarnBerryConfigHook"
 }
