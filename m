From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] build-support/php: make shellcheck happy
Date: Sun, 22 Jun 2025 21:00:54 +0000
Message-ID: <419094.patch.767ed2a8d070@nixpkgs.nixlore.dev>
In-Reply-To: <419094@nixpkgs.nixlore.dev>
References: <419094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419094/commits/767ed2a8d070845ba5230afd250eb5d16a5bcebc
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../v2/hooks/composer-install-hook.sh         | 11 ++++---
 .../builders/v2/hooks/composer-vendor-hook.sh | 31 +++++++++++--------
 .../builders/v2/hooks/php-script-utils.bash   |  2 ++
 3 files changed, 27 insertions(+), 17 deletions(-)

diff --git a/pkgs/build-support/php/builders/v2/hooks/composer-install-hook.sh b/pkgs/build-support/php/builders/v2/hooks/composer-install-hook.sh
index 9458375dcd8b..4e3eba5f0785 100644
--- a/pkgs/build-support/php/builders/v2/hooks/composer-install-hook.sh
+++ b/pkgs/build-support/php/builders/v2/hooks/composer-install-hook.sh
@@ -1,4 +1,6 @@
-declare -g version
+# shellcheck shell=bash
+
+declare -g out
 declare -g pname
 declare -g composerVendor
 declare -g -i composerStrictValidation="${composerStrictValidation:-0}"
@@ -8,6 +10,7 @@ preBuildHooks+=(composerInstallBuildHook)
 preCheckHooks+=(composerInstallCheckHook)
 preInstallHooks+=(composerInstallInstallHook)
 
+# shellcheck source=/dev/null
 source @phpScriptUtils@
 
 composerInstallConfigureHook() {
@@ -20,10 +23,10 @@ composerInstallConfigureHook() {
     exit 1
   fi
 
-  install -Dm644 ${composerVendor}/composer.json .
+  install -Dm644 "${composerVendor}"/composer.json .
 
   if [[ -f "${composerVendor}/composer.lock" ]]; then
-    install -Dm644 ${composerVendor}/composer.lock .
+    install -Dm644 "${composerVendor}"/composer.lock .
   fi
 
   if [[ -f "composer.lock" ]]; then
@@ -52,7 +55,7 @@ composerInstallCheckHook() {
 composerInstallInstallHook() {
   echo "Executing composerInstallInstallHook"
 
-  cp -ar ${composerVendor}/* .
+  cp -ar "${composerVendor}"/* .
 
   # Copy the relevant files only in the store.
   mkdir -p "$out"/share/php/"${pname}"
diff --git a/pkgs/build-support/php/builders/v2/hooks/composer-vendor-hook.sh b/pkgs/build-support/php/builders/v2/hooks/composer-vendor-hook.sh
index 6116fe35452d..867ee1189b94 100644
--- a/pkgs/build-support/php/builders/v2/hooks/composer-vendor-hook.sh
+++ b/pkgs/build-support/php/builders/v2/hooks/composer-vendor-hook.sh
@@ -1,5 +1,10 @@
+# shellcheck shell=bash
+
+# shellcheck source=/dev/null
 source @phpScriptUtils@
 
+declare -g out
+declare -g composerLock
 declare -g composerNoDev="${composerNoDev:+--no-dev}"
 declare -g composerNoPlugins="${composerNoPlugins:+--no-plugins}"
 declare -g composerNoScripts="${composerNoScripts:+--no-scripts}"
@@ -20,7 +25,7 @@ composerVendorConfigureHook() {
 
   if [[ -e "$composerLock" ]]; then
     echo -e "\e[32mUsing user provided \`composer.lock\` file from \`$composerLock\`\e[0m"
-    install -Dm644 $composerLock ./composer.lock
+    install -Dm644 "$composerLock" ./composer.lock
   fi
 
   if [[ ! -f "composer.lock" ]]; then
@@ -30,13 +35,13 @@ composerVendorConfigureHook() {
       --no-interaction \
       --no-progress \
       --optimize-autoloader \
-      ${composerNoDev} \
-      ${composerNoPlugins} \
-      ${composerNoScripts} \
+      "${composerNoDev}" \
+      "${composerNoPlugins}" \
+      "${composerNoScripts}" \
       update
 
     if [[ -f "composer.lock" ]]; then
-      install -Dm644 composer.lock -t $out/
+      install -Dm644 composer.lock -t "$out"/
 
       echo
       echo -e "\e[31mERROR: No composer.lock found\e[0m"
@@ -74,9 +79,9 @@ composerVendorBuildHook() {
     --no-interaction \
     --no-progress \
     --optimize-autoloader \
-    ${composerNoDev} \
-    ${composerNoPlugins} \
-    ${composerNoScripts} \
+    "${composerNoDev}" \
+    "${composerNoPlugins}" \
+    "${composerNoScripts}" \
     install
 
   echo "Finished composerVendorBuildHook"
@@ -93,9 +98,9 @@ composerVendorCheckHook() {
 composerVendorInstallHook() {
   echo "Executing composerVendorInstallHook"
 
-  mkdir -p $out
+  mkdir -p "$out"
 
-  cp -ar composer.json $(composer config vendor-dir) $out/
+  cp -ar composer.json "$(composer config vendor-dir)" "$out"/
   mapfile -t installer_paths < <(jq -r -c 'try((.extra."installer-paths") | keys[])' composer.json)
 
   for installer_path in "${installer_paths[@]}"; do
@@ -104,16 +109,16 @@ composerVendorInstallHook() {
     out_installer_path="$out/${installer_path/\{\$name\}*/}"
     # Copy the installer path if it exists
     if [[ -d "$installer_path" ]]; then
-      mkdir -p $(dirname "$out_installer_path")
+      mkdir -p "$(dirname "$out_installer_path")"
       echo -e "\e[32mCopying installer path $installer_path to $out_installer_path\e[0m"
       cp -ar "$installer_path" "$out_installer_path"
       # Strip out the git repositories
-      find $out_installer_path -name .git -type d -prune -print -exec rm -rf {} ";"
+      find "$out_installer_path" -name .git -type d -prune -print -exec rm -rf {} ";"
     fi
   done
 
   if [[ -f "composer.lock" ]]; then
-    cp -ar composer.lock $out/
+    cp -ar composer.lock "$out"/
   fi
 
   echo "Finished composerVendorInstallHook"
diff --git a/pkgs/build-support/php/builders/v2/hooks/php-script-utils.bash b/pkgs/build-support/php/builders/v2/hooks/php-script-utils.bash
index 42c1e61acb17..bec552bfaa46 100644
--- a/pkgs/build-support/php/builders/v2/hooks/php-script-utils.bash
+++ b/pkgs/build-support/php/builders/v2/hooks/php-script-utils.bash
@@ -1,3 +1,5 @@
+# shellcheck shell=bash
+
 declare -g version
 declare -g -i composerStrictValidation="${composerStrictValidation:-0}"
 
