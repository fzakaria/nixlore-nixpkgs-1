From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] npmHooks.npmInstallHook: improve sh indentation a bit
Date: Sun, 18 Aug 2024 06:15:41 +0000
Message-ID: <335523.patch.a65c22688c1e@nixpkgs.nixlore.dev>
In-Reply-To: <335523@nixpkgs.nixlore.dev>
References: <335523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335523/commits/a65c22688c1ea9da130822f8262368e1bc0f4e0b
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hooks/npm-install-hook.sh                 | 26 +++++++++++++++++--
 1 file changed, 24 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/node/build-npm-package/hooks/npm-install-hook.sh b/pkgs/build-support/node/build-npm-package/hooks/npm-install-hook.sh
index 750ed421789f..bf7f2c18cc46 100644
--- a/pkgs/build-support/node/build-npm-package/hooks/npm-install-hook.sh
+++ b/pkgs/build-support/node/build-npm-package/hooks/npm-install-hook.sh
@@ -12,7 +12,22 @@ npmInstallHook() {
         local dest="$packageOut/$(dirname "$file")"
         mkdir -p "$dest"
         cp "${npmWorkspace-.}/$file" "$dest"
-    done < <(@jq@ --raw-output '.[0].files | map(.path | select(. | startswith("node_modules/") | not)) | join("\n")' <<< "$(npm_config_cache="$HOME/.npm" npm pack --json --dry-run --loglevel=warn --no-foreground-scripts ${npmWorkspace+--workspace=$npmWorkspace} $npmPackFlags "${npmPackFlagsArray[@]}" $npmFlags "${npmFlagsArray[@]}")")
+    done < <(@jq@ --raw-output \
+        '.[0].files
+            | map(.path | select(. | startswith("node_modules/") | not))
+            | join("\n")
+        ' <<< "$(npm_config_cache="$HOME/.npm" npm pack \
+            --json \
+            --dry-run \
+            --loglevel=warn \
+            --no-foreground-scripts \
+            ${npmWorkspace+--workspace=$npmWorkspace} \
+            $npmPackFlags \
+            "${npmPackFlagsArray[@]}" \
+            $npmFlags \
+            "${npmFlagsArray[@]}" \
+        )" \
+    )
 
     # Based on code from Python's buildPythonPackage wrap.sh script, for
     # supporting both the case when makeWrapperArgs is an array and a
@@ -44,7 +59,14 @@ npmInstallHook() {
 
     if [ ! -d "$nodeModulesPath" ]; then
         if [ -z "${dontNpmPrune-}" ]; then
-            if ! npm prune --omit=dev --no-save ${npmWorkspace+--workspace=$npmWorkspace} $npmPruneFlags "${npmPruneFlagsArray[@]}" $npmFlags "${npmFlagsArray[@]}"; then
+            if ! npm prune \
+              --omit=dev \
+              --no-save \
+              ''${npmWorkspace+--workspace=$npmWorkspace} \
+              $npmPruneFlags \
+              "${npmPruneFlagsArray[@]}" \
+              $npmFlags \
+              "${npmFlagsArray[@]}"; then
               echo
               echo
               echo "ERROR: npm prune step failed"
