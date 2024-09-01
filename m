From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waf: use nix*Log functions
Date: Sun, 01 Sep 2024 12:47:32 +0000
Message-ID: <338798.patch.def58974840e@nixpkgs.nixlore.dev>
In-Reply-To: <338798@nixpkgs.nixlore.dev>
References: <338798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338798/commits/def58974840e35e88ab9f63099f0d534e3d314c4
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waf/setup-hook.sh | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/wa/waf/setup-hook.sh b/pkgs/by-name/wa/waf/setup-hook.sh
index 692341fb5a04..835d55f76774 100644
--- a/pkgs/by-name/wa/waf/setup-hook.sh
+++ b/pkgs/by-name/wa/waf/setup-hook.sh
@@ -4,7 +4,7 @@ wafConfigurePhase() {
     runHook preConfigure
 
     if ! [ -f "${wafPath:=./waf}" ]; then
-        echo "copying waf to $wafPath..."
+        nixInfoLog "${FUNCNAME[0]}: copying waf to $wafPath..."
         cp @waf@/bin/waf "$wafPath"
     fi
 
@@ -19,17 +19,17 @@ wafConfigurePhase() {
     local flagsArray=( $prefixFlag )
     concatTo flagsArray wafConfigureFlags wafConfigureFlagsArray wafConfigureTargets=configure
 
-    echoCmd 'waf configure flags' "${flagsArray[@]}"
+    nixInfoLog "${FUNCNAME[0]}: configure flags: ${flagsArray[@]}"
     python "$wafPath" "${flagsArray[@]}"
 
     if ! [[ -v enableParallelBuilding ]]; then
         enableParallelBuilding=1
-        echo "waf: enabled parallel building"
+        nixInfoLog "${FUNCNAME[0]}: enabled parallel building"
     fi
 
     if ! [[ -v enableParallelInstalling ]]; then
         enableParallelInstalling=1
-        echo "waf: enabled parallel installing"
+        nixInfoLog "${FUNCNAME[0]}: enabled parallel installing"
     fi
 
     runHook postConfigure
@@ -41,7 +41,7 @@ wafBuildPhase () {
     local flagsArray=( ${enableParallelBuilding:+-j ${NIX_BUILD_CORES}} )
     concatTo flagsArray wafFlags wafFlagsArray wafBuildFlags wafBuildFlagsArray wafBuildTargets=build
 
-    echoCmd 'waf build flags' "${flagsArray[@]}"
+    nixInfoLog "${FUNCNAME[0]}: build flags: ${flagsArray[@]}"
     python "$wafPath" "${flagsArray[@]}"
 
     runHook postBuild
@@ -57,7 +57,7 @@ wafInstallPhase() {
     local flagsArray=( ${enableParallelInstalling:+-j ${NIX_BUILD_CORES}} )
     concatTo flagsArray wafFlags wafFlagsArray wafInstallFlags wafInstallFlagsArray wafInstallTargets=install
 
-    echoCmd 'waf install flags' "${flagsArray[@]}"
+    nixInfoLog "${FUNCNAME[0]}: install flags: ${flagsArray[@]}"
     python "$wafPath" "${flagsArray[@]}"
 
     runHook postInstall
@@ -65,12 +65,15 @@ wafInstallPhase() {
 
 if [ -z "${dontUseWafConfigure-}" ] && [ -z "${configurePhase-}" ]; then
     configurePhase=wafConfigurePhase
+    nixInfoLog "${FUNCNAME[0]}: set configurePhase to wafConfigurePhase"
 fi
 
 if [ -z "${dontUseWafBuild-}" ] && [ -z "${buildPhase-}" ]; then
     buildPhase=wafBuildPhase
+    nixInfoLog "${FUNCNAME[0]}: set buildPhase to wafBuildPhase"
 fi
 
 if [ -z "${dontUseWafInstall-}" ] && [ -z "${installPhase-}" ]; then
     installPhase=wafInstallPhase
+    nixInfoLog "${FUNCNAME[0]}: set installPhase to wafInstallPhase"
 fi
