From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pnpm.configHook: improve error message when install fails due to old hash
Date: Mon, 14 Apr 2025 16:21:11 +0000
Message-ID: <398608.patch.bf9258e1bd90@nixpkgs.nixlore.dev>
In-Reply-To: <398608@nixpkgs.nixlore.dev>
References: <398608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398608/commits/bf9258e1bd9000bfd48df6ccfd804a8c603827bc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 301386770209a734cc7c64918a39136a74c83d9f)
---
 .../tools/pnpm/fetch-deps/pnpm-config-hook.sh      | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/pnpm/fetch-deps/pnpm-config-hook.sh b/pkgs/development/tools/pnpm/fetch-deps/pnpm-config-hook.sh
index 09652b8c6965..f66f06c0a867 100644
--- a/pkgs/development/tools/pnpm/fetch-deps/pnpm-config-hook.sh
+++ b/pkgs/development/tools/pnpm/fetch-deps/pnpm-config-hook.sh
@@ -44,11 +44,23 @@ pnpmConfigHook() {
 
     runHook prePnpmInstall
 
-    pnpm install \
+    if ! pnpm install \
         --offline \
         --ignore-scripts \
         "${pnpmInstallFlags[@]}" \
         --frozen-lockfile
+    then
+        echo
+        echo "ERROR: pnpm failed to install dependencies"
+        echo
+        echo "If you see ERR_PNPM_NO_OFFLINE_TARBALL above this, follow these to fix the issue:"
+        echo '1. Set pnpmDeps.hash to "" (empty string)'
+        echo "2. Build the derivation and wait for it to fail with a hash mismatch"
+        echo "3. Copy the 'got: sha256-' value back into the pnpmDeps.hash field"
+        echo
+
+        exit 1
+    fi
 
 
     echo "Patching scripts"
