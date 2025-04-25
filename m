From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] yarn-berry.yarnBerryConfigHook: patch shebangs before running scripts
Date: Fri, 25 Apr 2025 21:19:04 +0000
Message-ID: <401889.patch.e14d482df6bd@nixpkgs.nixlore.dev>
In-Reply-To: <401889@nixpkgs.nixlore.dev>
References: <401889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401889/commits/e14d482df6bde9b7ef5ffd79a041a95084b79445
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yarn-berry/fetcher/yarn-berry-config-hook.sh | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ya/yarn-berry/fetcher/yarn-berry-config-hook.sh b/pkgs/by-name/ya/yarn-berry/fetcher/yarn-berry-config-hook.sh
index 65c4e3e689ad..3d3a39ad210b 100644
--- a/pkgs/by-name/ya/yarn-berry/fetcher/yarn-berry-config-hook.sh
+++ b/pkgs/by-name/ya/yarn-berry/fetcher/yarn-berry-config-hook.sh
@@ -75,6 +75,8 @@ yarnBerryConfigHook() {
     export npm_config_nodedir="@nodeSrc@"
     export npm_config_node_gyp="@nodeGyp@"
 
+    YARN_IGNORE_PATH=1 @yarn_offline@ install --mode=skip-build
+    patchShebangs node_modules
     YARN_IGNORE_PATH=1 @yarn_offline@ install --inline-builds
 
     echo "finished yarnBerryConfigHook"
