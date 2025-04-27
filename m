From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] yarn-berry.yarnBerryConfigHook: Add --inline-builds for git prepack too
Date: Sun, 27 Apr 2025 10:50:55 +0000
Message-ID: <402251.patch.2232ace41941@nixpkgs.nixlore.dev>
In-Reply-To: <402251@nixpkgs.nixlore.dev>
References: <402251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402251/commits/2232ace41941d77e6cc88169a3f8ab832b7af102
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yarn-berry/fetcher/yarn-berry-config-hook.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ya/yarn-berry/fetcher/yarn-berry-config-hook.sh b/pkgs/by-name/ya/yarn-berry/fetcher/yarn-berry-config-hook.sh
index 0fda1c6e1c1a..6c6cde8d0bd0 100644
--- a/pkgs/by-name/ya/yarn-berry/fetcher/yarn-berry-config-hook.sh
+++ b/pkgs/by-name/ya/yarn-berry/fetcher/yarn-berry-config-hook.sh
@@ -75,7 +75,7 @@ yarnBerryConfigHook() {
     export npm_config_nodedir="@nodeSrc@"
     export npm_config_node_gyp="@nodeGyp@"
 
-    YARN_IGNORE_PATH=1 @yarn_offline@ install --mode=skip-build
+    YARN_IGNORE_PATH=1 @yarn_offline@ install --mode=skip-build --inline-builds
     if [[ -z "${dontYarnBerryPatchShebangs-}" ]]; then
       echo "Running patchShebangs in between the Link and the Build step..."
       patchShebangs node_modules
