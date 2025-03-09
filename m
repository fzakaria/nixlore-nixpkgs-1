From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pnpm.fetchDeps: ignore packageManager field in package.json
Date: Sun, 09 Mar 2025 09:01:45 +0000
Message-ID: <388395.patch.3ded32d70534@nixpkgs.nixlore.dev>
In-Reply-To: <388395@nixpkgs.nixlore.dev>
References: <388395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388395/commits/3ded32d70534e7f6616723d2684e0e98b586ccc0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4bf7bc6bfe0a86326dfed07e3ee7ccb6d5b59f6f)
---
 pkgs/development/tools/pnpm/fetch-deps/default.nix         | 7 +++++++
 pkgs/development/tools/pnpm/fetch-deps/pnpm-config-hook.sh | 7 +++++++
 2 files changed, 14 insertions(+)

diff --git a/pkgs/development/tools/pnpm/fetch-deps/default.nix b/pkgs/development/tools/pnpm/fetch-deps/default.nix
index eb4d7ceabbc6..7e2b82d9b414 100644
--- a/pkgs/development/tools/pnpm/fetch-deps/default.nix
+++ b/pkgs/development/tools/pnpm/fetch-deps/default.nix
@@ -68,6 +68,13 @@
             fi
 
             export HOME=$(mktemp -d)
+
+            # If the packageManager field in package.json is set to a different pnpm version than what is in nixpkgs,
+            # any pnpm command would fail in that directory, the following disables this
+            pushd ..
+            pnpm config set manage-package-manager-versions false
+            popd
+
             pnpm config set store-dir $out
             # Some packages produce platform dependent outputs. We do not want to cache those in the global store
             pnpm config set side-effects-cache false
diff --git a/pkgs/development/tools/pnpm/fetch-deps/pnpm-config-hook.sh b/pkgs/development/tools/pnpm/fetch-deps/pnpm-config-hook.sh
index a47e3184e9cb..09652b8c6965 100644
--- a/pkgs/development/tools/pnpm/fetch-deps/pnpm-config-hook.sh
+++ b/pkgs/development/tools/pnpm/fetch-deps/pnpm-config-hook.sh
@@ -20,6 +20,13 @@ pnpmConfigHook() {
     cp -Tr "$pnpmDeps" "$STORE_PATH"
     chmod -R +w "$STORE_PATH"
 
+
+    # If the packageManager field in package.json is set to a different pnpm version than what is in nixpkgs,
+    # any pnpm command would fail in that directory, the following disables this
+    pushd ..
+    pnpm config set manage-package-manager-versions false
+    popd
+
     pnpm config set store-dir "$STORE_PATH"
 
     if [[ -n "$pnpmWorkspace" ]]; then
