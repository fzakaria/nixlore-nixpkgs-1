From: "lelgenio" <lelgenio@lelgenio.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] npmFixupHook: extract from npmInstallHook
Date: Sun, 18 Aug 2024 04:11:23 +0000
Message-ID: <335504.patch.1863d764fb0f@nixpkgs.nixlore.dev>
In-Reply-To: <335504@nixpkgs.nixlore.dev>
References: <335504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335504/commits/1863d764fb0f0c18990ac8670b56105573a60574
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`npmInstallHook` currently performs a prune step to remove unnecessary dependencies from node_modules.
This behavior makes more sense as the `fixupPhase`, filling a similar role to stripping binary files.
---
 .../node/build-npm-package/default.nix        |  3 ++
 .../node/build-npm-package/hooks/default.nix  |  8 ++++
 .../build-npm-package/hooks/npm-fixup-hook.sh | 38 +++++++++++++++++++
 .../hooks/npm-install-hook.sh                 | 15 --------
 4 files changed, 49 insertions(+), 15 deletions(-)
 create mode 100644 pkgs/build-support/node/build-npm-package/hooks/npm-fixup-hook.sh

diff --git a/pkgs/build-support/node/build-npm-package/default.nix b/pkgs/build-support/node/build-npm-package/default.nix
index 4bcbf3f14f2f..491189d32758 100644
--- a/pkgs/build-support/node/build-npm-package/default.nix
+++ b/pkgs/build-support/node/build-npm-package/default.nix
@@ -55,6 +55,8 @@
 , npmBuildHook ? null
   # Custom npmInstallHook
 , npmInstallHook ? null
+  # Custom npmFixupHook
+, npmFixupHook ? null
 , ...
 } @ args:
 
@@ -74,6 +76,7 @@ stdenv.mkDerivation (args // {
       (if npmConfigHook != null then npmConfigHook else npmHooks.npmConfigHook)
       (if npmBuildHook != null then npmBuildHook else npmHooks.npmBuildHook)
       (if npmInstallHook != null then npmInstallHook else npmHooks.npmInstallHook)
+      (if npmFixupHook != null then npmFixupHook else npmHooks.npmFixupHook)
       nodejs.python
     ]
     ++ lib.optionals stdenv.isDarwin [ cctools ];
diff --git a/pkgs/build-support/node/build-npm-package/hooks/default.nix b/pkgs/build-support/node/build-npm-package/hooks/default.nix
index 36f0319e3d23..4f16756084d6 100644
--- a/pkgs/build-support/node/build-npm-package/hooks/default.nix
+++ b/pkgs/build-support/node/build-npm-package/hooks/default.nix
@@ -45,4 +45,12 @@
         jq = "${jq}/bin/jq";
       };
     } ./npm-install-hook.sh;
+
+  npmFixupHook = makeSetupHook
+    {
+      name = "npm-fixup-hook";
+      substitutions = {
+        jq = "${jq}/bin/jq";
+      };
+    } ./npm-fixup-hook.sh;
 }
diff --git a/pkgs/build-support/node/build-npm-package/hooks/npm-fixup-hook.sh b/pkgs/build-support/node/build-npm-package/hooks/npm-fixup-hook.sh
new file mode 100644
index 000000000000..07f69962ab1c
--- /dev/null
+++ b/pkgs/build-support/node/build-npm-package/hooks/npm-fixup-hook.sh
@@ -0,0 +1,38 @@
+# shellcheck shell=bash
+
+npmFixupHook() {
+    echo "Executing npmFixupHook"
+
+    runHook preFixup
+
+    local -r packageOut="$out/lib/node_modules/$(@jq@ --raw-output '.name' package.json)"
+    local -r nodeModulesPath="$packageOut/node_modules"
+
+    if [ -d "$nodeModulesPath" ]; then
+        pushd "$packageOut"
+
+        if ! npm prune --omit=dev --no-save ${npmWorkspace+--workspace=$npmWorkspace} $npmPruneFlags "${npmPruneFlagsArray[@]}" $npmFlags "${npmFlagsArray[@]}"; then
+          echo
+          echo
+          echo "ERROR: npm prune step failed"
+          echo
+          echo 'If npm tried to download additional dependencies above, try setting `dontNpmPrune = true`.'
+          echo
+
+          exit 1
+        fi
+
+        find node_modules -maxdepth 1 -type d -empty -delete
+
+        popd
+    fi
+
+    runHook postFixup
+
+    echo "Finished npmFixupHook"
+}
+
+# keep dontNpmPrune for backwards compatibility
+if [ -z "${dontNpmPrune-}" ] && [ -z "${dontNpmFixup-}" ] && [ -z "${fixupPhase-}" ]; then
+    fixupPhase=npmFixupHook
+fi
diff --git a/pkgs/build-support/node/build-npm-package/hooks/npm-install-hook.sh b/pkgs/build-support/node/build-npm-package/hooks/npm-install-hook.sh
index 750ed421789f..58f60a9e0e5b 100644
--- a/pkgs/build-support/node/build-npm-package/hooks/npm-install-hook.sh
+++ b/pkgs/build-support/node/build-npm-package/hooks/npm-install-hook.sh
@@ -43,21 +43,6 @@ npmInstallHook() {
     local -r nodeModulesPath="$packageOut/node_modules"
 
     if [ ! -d "$nodeModulesPath" ]; then
-        if [ -z "${dontNpmPrune-}" ]; then
-            if ! npm prune --omit=dev --no-save ${npmWorkspace+--workspace=$npmWorkspace} $npmPruneFlags "${npmPruneFlagsArray[@]}" $npmFlags "${npmFlagsArray[@]}"; then
-              echo
-              echo
-              echo "ERROR: npm prune step failed"
-              echo
-              echo 'If npm tried to download additional dependencies above, try setting `dontNpmPrune = true`.'
-              echo
-
-              exit 1
-            fi
-        fi
-
-        find node_modules -maxdepth 1 -type d -empty -delete
-
         cp -r node_modules "$nodeModulesPath"
     fi
 
