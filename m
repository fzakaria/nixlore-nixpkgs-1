From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/48] scons: fix with __structuredAttrs
Date: Fri, 27 Oct 2023 11:34:33 +0000
Message-ID: <263773.patch.874bd058bbc2@nixpkgs.nixlore.dev>
In-Reply-To: <263773@nixpkgs.nixlore.dev>
References: <263773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263773/commits/874bd058bbc22fb12a324bbb868f3f24db6604b2
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/build-managers/scons/setup-hook.sh  | 25 ++++++++++++-------
 1 file changed, 16 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/tools/build-managers/scons/setup-hook.sh b/pkgs/development/tools/build-managers/scons/setup-hook.sh
index bfd8f3cc07b9..0487a5e75a0e 100644
--- a/pkgs/development/tools/build-managers/scons/setup-hook.sh
+++ b/pkgs/development/tools/build-managers/scons/setup-hook.sh
@@ -1,5 +1,12 @@
 # shellcheck shell=bash disable=SC2206
 
+if [ -z "$__structuredAttrs" ]; then
+    buildFlags=(${buildFlags[*]})
+    sconsFlags=(${sconsFlags[*]})
+    installFlags=(${installFlags[*]})
+    installTargets=(${installTargets[*]})
+fi
+
 sconsBuildPhase() {
     runHook preBuild
 
@@ -8,13 +15,13 @@ sconsBuildPhase() {
     fi
 
     if [ -z "${dontAddPrefix:-}" ] && [ -n "$prefix" ]; then
-        buildFlags="${prefixKey:-prefix=}$prefix $buildFlags"
+        buildFlags=("${prefixKey:-prefix=}$prefix" "${buildFlags[@]}")
     fi
 
     local flagsArray=(
       ${enableParallelBuilding:+-j${NIX_BUILD_CORES}}
-      $sconsFlags ${sconsFlagsArray[@]}
-      $buildFlags ${buildFlagsArray[@]}
+      "${sconsFlags[@]}" "${sconsFlagsArray[@]}"
+      "${buildFlags[@]}" "${buildFlagsArray[@]}"
     )
 
     echoCmd 'scons build flags' "${flagsArray[@]}"
@@ -31,14 +38,14 @@ sconsInstallPhase() {
     fi
 
     if [ -z "${dontAddPrefix:-}" ] && [ -n "$prefix" ]; then
-        installFlags="${prefixKey:-prefix=}$prefix $installFlags"
+        installFlags=("${prefixKey:-prefix=}$prefix" "${installFlags[@]}")
     fi
 
     local flagsArray=(
         ${enableParallelInstalling:+-j${NIX_BUILD_CORES}}
-        $sconsFlags ${sconsFlagsArray[@]}
-        $installFlags ${installFlagsArray[@]}
-        ${installTargets:-install}
+        "${sconsFlags[@]}" "${sconsFlagsArray[@]}"
+        "${installFlags[@]}" "${installFlagsArray[@]}"
+        "${installTargets[@]:-install}"
     )
 
     echoCmd 'scons install flags' "${flagsArray[@]}"
@@ -63,8 +70,8 @@ sconsCheckPhase() {
     else
         local flagsArray=(
             ${enableParallelChecking:+-j${NIX_BUILD_CORES}}
-            $sconsFlags ${sconsFlagsArray[@]}
-            ${checkFlagsArray[@]}
+            "${sconsFlags[@]}" "${sconsFlagsArray[@]}"
+            "${checkFlagsArray[@]}"
         )
 
         echoCmd 'scons check flags' "${flagsArray[@]}"
