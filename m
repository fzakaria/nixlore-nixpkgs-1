From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] build-support/php: improve PHP builder
Date: Tue, 14 Jan 2025 05:37:33 +0000
Message-ID: <373641.patch.86034dcaaf1e@nixpkgs.nixlore.dev>
In-Reply-To: <373641@nixpkgs.nixlore.dev>
References: <373641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373641/commits/86034dcaaf1e1b1320b21e2fbe5ac771debb2baf
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update provide a new feature that allows to build packages without `composer.lock` file (e.g. PHP CodeSniffer).

(cherry picked from commit 1aeb9801ef6cc324f521a511ff05409227774f84)
---
 .../v2/hooks/composer-install-hook.sh         | 37 +++----------
 .../builders/v2/hooks/composer-vendor-hook.sh | 54 +++++++++++--------
 2 files changed, 40 insertions(+), 51 deletions(-)

diff --git a/pkgs/build-support/php/builders/v2/hooks/composer-install-hook.sh b/pkgs/build-support/php/builders/v2/hooks/composer-install-hook.sh
index 0b04af622233..95901469f8f9 100644
--- a/pkgs/build-support/php/builders/v2/hooks/composer-install-hook.sh
+++ b/pkgs/build-support/php/builders/v2/hooks/composer-install-hook.sh
@@ -21,38 +21,17 @@ composerInstallConfigureHook() {
         exit 1
     fi
 
-    install -Dm644 ${composerVendor}/composer.{json,lock} .
-
-    if [[ ! -f "composer.lock" ]]; then
-        composer \
-            --no-install \
-            --no-interaction \
-            --no-progress \
-            --optimize-autoloader \
-            ${composerNoDev:+--no-dev} \
-            ${composerNoPlugins:+--no-plugins} \
-            ${composerNoScripts:+--no-scripts} \
-            update
-
-        install -Dm644 composer.lock -t $out/
-
-        echo
-        echo -e "\e[31mERROR: No composer.lock found\e[0m"
-        echo
-        echo -e '\e[31mNo composer.lock file found, consider adding one to your repository to ensure reproducible builds.\e[0m'
-        echo -e "\e[31mIn the meantime, a composer.lock file has been generated for you in $out/composer.lock\e[0m"
-        echo
-        echo -e '\e[31mTo fix the issue:\e[0m'
-        echo -e "\e[31m1. Copy the composer.lock file from $out/composer.lock to the project's source:\e[0m"
-        echo -e "\e[31m  cp $out/composer.lock <path>\e[0m"
-        echo -e '\e[31m2. Add the composerLock attribute, pointing to the copied composer.lock file:\e[0m'
-        echo -e '\e[31m  composerLock = ./composer.lock;\e[0m'
-        echo
+    install -Dm644 ${composerVendor}/composer.json .
 
-        exit 1
+    if [[ -f "${composerVendor}/composer.lock" ]]; then
+        install -Dm644 ${composerVendor}/composer.lock .
+    fi
+
+    if [[ -f "composer.lock" ]]; then
+        chmod +w composer.lock
     fi
 
-    chmod +w composer.{json,lock}
+    chmod +w composer.json
 
     echo "Finished composerInstallConfigureHook"
 }
diff --git a/pkgs/build-support/php/builders/v2/hooks/composer-vendor-hook.sh b/pkgs/build-support/php/builders/v2/hooks/composer-vendor-hook.sh
index 24f3eaa2744e..29bc95909d6f 100644
--- a/pkgs/build-support/php/builders/v2/hooks/composer-vendor-hook.sh
+++ b/pkgs/build-support/php/builders/v2/hooks/composer-vendor-hook.sh
@@ -22,8 +22,10 @@ composerVendorConfigureHook() {
         install -Dm644 $composerLock ./composer.lock
     fi
 
+
     if [[ ! -f "composer.lock" ]]; then
         composer \
+            --no-cache \
             --no-install \
             --no-interaction \
             --no-progress \
@@ -33,25 +35,31 @@ composerVendorConfigureHook() {
             ${composerNoScripts:+--no-scripts} \
             update
 
-        install -Dm644 composer.lock -t $out/
-
-        echo
-        echo -e "\e[31mERROR: No composer.lock found\e[0m"
-        echo
-        echo -e '\e[31mNo composer.lock file found, consider adding one to your repository to ensure reproducible builds.\e[0m'
-        echo -e "\e[31mIn the meantime, a composer.lock file has been generated for you in $out/composer.lock\e[0m"
-        echo
-        echo -e '\e[31mTo fix the issue:\e[0m'
-        echo -e "\e[31m1. Copy the composer.lock file from $out/composer.lock to the project's source:\e[0m"
-        echo -e "\e[31m  cp $out/composer.lock <path>\e[0m"
-        echo -e '\e[31m2. Add the composerLock attribute, pointing to the copied composer.lock file:\e[0m'
-        echo -e '\e[31m  composerLock = ./composer.lock;\e[0m'
-        echo
-
-        exit 1
+        if [[ -f "composer.lock" ]]; then
+            install -Dm644 composer.lock -t $out/
+
+            echo
+            echo -e "\e[31mERROR: No composer.lock found\e[0m"
+            echo
+            echo -e '\e[31mNo composer.lock file found, consider adding one to your repository to ensure reproducible builds.\e[0m'
+            echo -e "\e[31mIn the meantime, a composer.lock file has been generated for you in $out/composer.lock\e[0m"
+            echo
+            echo -e '\e[31mTo fix the issue:\e[0m'
+            echo -e "\e[31m1. Copy the composer.lock file from $out/composer.lock to the project's source:\e[0m"
+            echo -e "\e[31m  cp $out/composer.lock <path>\e[0m"
+            echo -e '\e[31m2. Add the composerLock attribute, pointing to the copied composer.lock file:\e[0m'
+            echo -e '\e[31m  composerLock = ./composer.lock;\e[0m'
+            echo
+
+            exit 1
+        fi
+    fi
+
+    if [[ -f "composer.lock" ]]; then
+        chmod +w composer.lock
     fi
 
-    chmod +w composer.{json,lock}
+    chmod +w composer.json
 
     echo "Finished composerVendorConfigureHook"
 }
@@ -62,10 +70,7 @@ composerVendorBuildHook() {
     setComposerEnvVariables
 
     composer \
-        `# The acpu-autoloader is not reproducible and has to be disabled.` \
-        `# Upstream PR: https://github.com/composer/composer/pull/12090` \
-        `# --apcu-autoloader` \
-        `# --apcu-autoloader-prefix="$(jq -r -c 'try ."content-hash"' < composer.lock)"` \
+        --no-cache \
         --no-interaction \
         --no-progress \
         --optimize-autoloader \
@@ -89,7 +94,12 @@ composerVendorInstallHook() {
     echo "Executing composerVendorInstallHook"
 
     mkdir -p $out
-    cp -ar composer.{json,lock} $(composer config vendor-dir) $out/
+
+    cp -ar composer.json $(composer config vendor-dir) $out/
+
+    if [[ -f "composer.lock" ]]; then
+        cp -ar composer.lock $(composer config vendor-dir) $out/
+    fi
 
     echo "Finished composerVendorInstallHook"
 }
