From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pnpm.configHook: set npm_config_{arch,platform}
Date: Sun, 06 Jul 2025 13:34:55 +0000
Message-ID: <422938.patch.bea64a7d3fbf@nixpkgs.nixlore.dev>
In-Reply-To: <422938@nixpkgs.nixlore.dev>
References: <422938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422938/commits/bea64a7d3fbf566d5a41777ab6ec741539b3777a
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pnpm uses the same `npm_config_*` naming as npm.

this fixes cross compilation for at least the following packages:

- jellyseerr
- karakeep
---
 pkgs/development/tools/pnpm/fetch-deps/default.nix         | 4 ++++
 pkgs/development/tools/pnpm/fetch-deps/pnpm-config-hook.sh | 2 ++
 2 files changed, 6 insertions(+)

diff --git a/pkgs/development/tools/pnpm/fetch-deps/default.nix b/pkgs/development/tools/pnpm/fetch-deps/default.nix
index 8e26d173fd90..f006a079ac05 100644
--- a/pkgs/development/tools/pnpm/fetch-deps/default.nix
+++ b/pkgs/development/tools/pnpm/fetch-deps/default.nix
@@ -130,5 +130,9 @@ in
   configHook = makeSetupHook {
     name = "pnpm-config-hook";
     propagatedBuildInputs = [ pnpm ];
+    substitutions = {
+      npmArch = stdenvNoCC.targetPlatform.node.arch;
+      npmPlatform = stdenvNoCC.targetPlatform.node.platform;
+    };
   } ./pnpm-config-hook.sh;
 }
diff --git a/pkgs/development/tools/pnpm/fetch-deps/pnpm-config-hook.sh b/pkgs/development/tools/pnpm/fetch-deps/pnpm-config-hook.sh
index f66f06c0a867..5e3c05b4c377 100644
--- a/pkgs/development/tools/pnpm/fetch-deps/pnpm-config-hook.sh
+++ b/pkgs/development/tools/pnpm/fetch-deps/pnpm-config-hook.sh
@@ -16,6 +16,8 @@ pnpmConfigHook() {
 
     export HOME=$(mktemp -d)
     export STORE_PATH=$(mktemp -d)
+    export npm_config_arch="@npmArch@"
+    export npm_config_platform="@npmPlatform@"
 
     cp -Tr "$pnpmDeps" "$STORE_PATH"
     chmod -R +w "$STORE_PATH"
