From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] npmHooks.npmInstallHook: allow to override prune part
Date: Sun, 18 Aug 2024 06:15:42 +0000
Message-ID: <335523.patch.32c5aca3bbce@nixpkgs.nixlore.dev>
In-Reply-To: <335523@nixpkgs.nixlore.dev>
References: <335523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335523/commits/32c5aca3bbceb033dbae4ed199536e699f123b19
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node/build-npm-package/hooks/default.nix  | 21 ++++++++++++++++
 .../hooks/npm-install-hook.sh                 | 24 +------------------
 2 files changed, 22 insertions(+), 23 deletions(-)

diff --git a/pkgs/build-support/node/build-npm-package/hooks/default.nix b/pkgs/build-support/node/build-npm-package/hooks/default.nix
index 36f0319e3d23..d85714274239 100644
--- a/pkgs/build-support/node/build-npm-package/hooks/default.nix
+++ b/pkgs/build-support/node/build-npm-package/hooks/default.nix
@@ -43,6 +43,27 @@
       substitutions = {
         hostNode = "${nodejs}/bin/node";
         jq = "${jq}/bin/jq";
+        prunePart = /* bash */ ''
+          if [ -z "''${dontNpmPrune-}" ]; then
+              if ! npm prune \
+                --omit=dev \
+                --no-save \
+                ''${npmWorkspace+--workspace=$npmWorkspace} \
+                $npmPruneFlags \
+                "''${npmPruneFlagsArray[@]}" \
+                $npmFlags \
+                "''${npmFlagsArray[@]}"; then
+                echo
+                echo
+                echo "ERROR: npm prune step failed"
+                echo
+                echo 'If npm tried to download additional dependencies above, try setting `dontNpmPrune = true`.'
+                echo
+
+                exit 1
+              fi
+          fi
+        '';
       };
     } ./npm-install-hook.sh;
 }
diff --git a/pkgs/build-support/node/build-npm-package/hooks/npm-install-hook.sh b/pkgs/build-support/node/build-npm-package/hooks/npm-install-hook.sh
index bf7f2c18cc46..089a22da3b3d 100644
--- a/pkgs/build-support/node/build-npm-package/hooks/npm-install-hook.sh
+++ b/pkgs/build-support/node/build-npm-package/hooks/npm-install-hook.sh
@@ -58,29 +58,7 @@ npmInstallHook() {
     local -r nodeModulesPath="$packageOut/node_modules"
 
     if [ ! -d "$nodeModulesPath" ]; then
-        if [ -z "${dontNpmPrune-}" ]; then
-            if ! npm prune \
-              --omit=dev \
-              --no-save \
-              ''${npmWorkspace+--workspace=$npmWorkspace} \
-              $npmPruneFlags \
-              "${npmPruneFlagsArray[@]}" \
-              $npmFlags \
-              "${npmFlagsArray[@]}"; then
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
-        cp -r node_modules "$nodeModulesPath"
+        @prunePart@
     fi
 
     runHook postInstall
