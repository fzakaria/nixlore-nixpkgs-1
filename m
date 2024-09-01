From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] bmake: use nix*Log in setup hook
Date: Sun, 01 Sep 2024 15:28:22 +0000
Message-ID: <338834.patch.7a9f947b2988@nixpkgs.nixlore.dev>
In-Reply-To: <338834@nixpkgs.nixlore.dev>
References: <338834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338834/commits/7a9f947b29884bf170df48b236a24403b54e8b00
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bm/bmake/setup-hook.sh | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/bm/bmake/setup-hook.sh b/pkgs/by-name/bm/bmake/setup-hook.sh
index d6a7c4aafa0f..acca59004730 100644
--- a/pkgs/by-name/bm/bmake/setup-hook.sh
+++ b/pkgs/by-name/bm/bmake/setup-hook.sh
@@ -17,7 +17,7 @@ bmakeBuildPhase() {
     )
     concatTo flagsArray makeFlags makeFlagsArray buildFlags buildFlagsArray
 
-    echoCmd 'build flags' "${flagsArray[@]}"
+    nixInfoLog "${FUNCNAME[0]}: flagsArray: ${flagsArray[@]}"
     bmake ${makefile:+-f $makefile} "${flagsArray[@]}"
 
     runHook postBuild
@@ -36,7 +36,7 @@ bmakeCheckPhase() {
     fi
 
     if [ -z "${checkTarget:-}" ]; then
-        echo "no test target found in bmake, doing nothing"
+        nixInfoLog "${FUNCNAME[0]}: no test target found in bmake, doing nothing"
     else
         local flagsArray=(
             ${enableParallelChecking:+-j${NIX_BUILD_CORES}}
@@ -44,7 +44,7 @@ bmakeCheckPhase() {
         )
         concatTo flagsArray makeFlags makeFlagsArray checkFlags=VERBOSE=y checkFlagsArray checkTarget
 
-        echoCmd 'check flags' "${flagsArray[@]}"
+        nixInfoLog "${FUNCNAME[0]}: flagsArray: ${flagsArray[@]}"
         bmake ${makefile:+-f $makefile} "${flagsArray[@]}"
     fi
 
@@ -64,7 +64,7 @@ bmakeInstallPhase() {
     )
     concatTo flagsArray makeFlags makeFlagsArray installFlags installFlagsArray installTargets=install
 
-    echoCmd 'install flags' "${flagsArray[@]}"
+    nixInfoLog "${FUNCNAME[0]}: flagsArray: ${flagsArray[@]}"
     bmake ${makefile:+-f $makefile} "${flagsArray[@]}"
 
     runHook postInstall
@@ -80,7 +80,7 @@ bmakeDistPhase() {
     local flagsArray=()
     concatTo flagsArray distFlags distFlagsArray distTarget=dist
 
-    echo 'dist flags: %q' "${flagsArray[@]}"
+    nixInfoLog "${FUNCNAME[0]}: flagsArray: ${flagsArray[@]}"
     bmake ${makefile:+-f $makefile} "${flagsArray[@]}"
 
     if [ "${dontCopyDist:-0}" != 1 ]; then
@@ -98,16 +98,20 @@ preConfigureHooks+=(addMakeFlags)
 
 if [ -z "${dontUseBmakeBuild-}" ] && [ -z "${buildPhase-}" ]; then
     buildPhase=bmakeBuildPhase
+    nixInfoLog "${FUNCNAME[0]}: set buildPhase to bmakeBuildPhase"
 fi
 
 if [ -z "${dontUseBmakeCheck-}" ] && [ -z "${checkPhase-}" ]; then
     checkPhase=bmakeCheckPhase
+    nixInfoLog "${FUNCNAME[0]}: set checkPhase to bmakeCheckPhase"
 fi
 
 if [ -z "${dontUseBmakeInstall-}" ] && [ -z "${installPhase-}" ]; then
     installPhase=bmakeInstallPhase
+    nixInfoLog "${FUNCNAME[0]}: set installPhase to bmakeInstallPhase"
 fi
 
 if [ -z "${dontUseBmakeDist-}" ] && [ -z "${distPhase-}" ]; then
     distPhase=bmakeDistPhase
+    nixInfoLog "${FUNCNAME[0]}: set distPhase to bmakeDistPhase"
 fi
