From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] meson: use nix*Log functions
Date: Sun, 01 Sep 2024 12:11:58 +0000
Message-ID: <338789.patch.d8464754cdc7@nixpkgs.nixlore.dev>
In-Reply-To: <338789@nixpkgs.nixlore.dev>
References: <338789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338789/commits/d8464754cdc7f9bc868180329dcb27f258e58b4e
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They are cleaner than echoCmd.
---
 pkgs/by-name/me/meson/setup-hook.sh | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/me/meson/setup-hook.sh b/pkgs/by-name/me/meson/setup-hook.sh
index 55ea8b5c1d97..db5349580ffa 100644
--- a/pkgs/by-name/me/meson/setup-hook.sh
+++ b/pkgs/by-name/me/meson/setup-hook.sh
@@ -26,21 +26,23 @@ mesonConfigurePhase() {
 
     concatTo flagsArray mesonFlags mesonFlagsArray
 
-    echoCmd 'mesonConfigurePhase flags' "${flagsArray[@]}"
+    nixInfoLog "${FUNCNAME[0]}: flagsArray: ${flagsArray[@]}"
 
     meson setup build "${flagsArray[@]}"
-    cd build || { echoCmd 'mesonConfigurePhase' "could not cd to build"; exit 1; }
+    cd build || { nixErrorLog "${FUNCNAME[0]}: could not cd to build"; exit 1; }
 
     if ! [[ -v enableParallelBuilding ]]; then
         enableParallelBuilding=1
-        echoCmd 'mesonConfigurePhase' "enabled parallel building"
+        nixInfoLog "${FUNCNAME[0]}: enabled parallel building"
     fi
 
     if [[ ${checkPhase-ninjaCheckPhase} = ninjaCheckPhase && -z $dontUseMesonCheck ]]; then
         checkPhase=mesonCheckPhase
+        nixInfoLog "${FUNCNAME[0]}: set checkPhase to mesonCheckPhase"
     fi
     if [[ ${installPhase-ninjaInstallPhase} = ninjaInstallPhase && -z $dontUseMesonInstall ]]; then
         installPhase=mesonInstallPhase
+        nixInfoLog "${FUNCNAME[0]}: set installPhase to mesonInstallPhase"
     fi
 
     runHook postConfigure
@@ -52,7 +54,7 @@ mesonCheckPhase() {
     local flagsArray=()
     concatTo flagsArray mesonCheckFlags mesonCheckFlagsArray
 
-    echoCmd 'mesonCheckPhase flags' "${flagsArray[@]}"
+    nixInfoLog "${FUNCNAME[0]}: flagsArray: ${flagsArray[@]}"
     meson test --no-rebuild --print-errorlogs "${flagsArray[@]}"
 
     runHook postCheck
@@ -68,7 +70,7 @@ mesonInstallPhase() {
     fi
     concatTo flagsArray mesonInstallFlags mesonInstallFlagsArray
 
-    echoCmd 'mesonInstallPhase flags' "${flagsArray[@]}"
+    nixInfoLog "${FUNCNAME[0]}: flagsArray: ${flagsArray[@]}"
     meson install --no-rebuild "${flagsArray[@]}"
 
     runHook postInstall
@@ -78,4 +80,5 @@ if [ -z "${dontUseMesonConfigure-}" ] && [ -z "${configurePhase-}" ]; then
     # shellcheck disable=SC2034
     setOutputFlags=
     configurePhase=mesonConfigurePhase
+    nixInfoLog "${FUNCNAME[0]}: set configurePhase to mesonConfigurePhase"
 fi
