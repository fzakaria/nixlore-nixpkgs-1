From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/48] meson: fix with structuredAttrs
Date: Fri, 27 Oct 2023 11:34:13 +0000
Message-ID: <263773.patch.c40f958ee615@nixpkgs.nixlore.dev>
In-Reply-To: <263773@nixpkgs.nixlore.dev>
References: <263773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263773/commits/c40f958ee615d4e6c7e29e5c979e04fb286605f2
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/build-managers/meson/setup-hook.sh  | 44 +++++++++++--------
 1 file changed, 26 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/tools/build-managers/meson/setup-hook.sh b/pkgs/development/tools/build-managers/meson/setup-hook.sh
index dc7780b2fd3d..cd94e688d188 100644
--- a/pkgs/development/tools/build-managers/meson/setup-hook.sh
+++ b/pkgs/development/tools/build-managers/meson/setup-hook.sh
@@ -1,26 +1,34 @@
 mesonConfigurePhase() {
     runHook preConfigure
 
+    if [ -z "$__structuredAttrs" ]; then
+        mesonFlags=(${mesonFlags[*]})
+        mesonCheckFlags=(${mesonCheckFlags[*]})
+        mesonInstallFlags=(${mesonInstallFlags[*]})
+    fi
+
     if [ -z "${dontAddPrefix-}" ]; then
-        mesonFlags="--prefix=$prefix $mesonFlags"
+        mesonFlags=("--prefix=$prefix" "${mesonFlags[@]}")
     fi
 
     # See multiple-outputs.sh and meson’s coredata.py
-    mesonFlags="\
-        --libdir=${!outputLib}/lib --libexecdir=${!outputLib}/libexec \
-        --bindir=${!outputBin}/bin --sbindir=${!outputBin}/sbin \
-        --includedir=${!outputInclude}/include \
-        --mandir=${!outputMan}/share/man --infodir=${!outputInfo}/share/info \
-        --localedir=${!outputLib}/share/locale \
-        -Dauto_features=${mesonAutoFeatures:-enabled} \
-        -Dwrap_mode=${mesonWrapMode:-nodownload} \
-        $mesonFlags"
+    mesonFlags=(
+        "--libdir=${!outputLib}/lib" "--libexecdir=${!outputLib}/libexec"
+        "--bindir=${!outputBin}/bin" "--sbindir=${!outputBin}/sbin"
+        "--includedir=${!outputInclude}/include"
+        "--mandir=${!outputMan}/share/man" "--infodir=${!outputInfo}/share/info"
+        "--localedir=${!outputLib}/share/locale"
+        "-Dauto_features=${mesonAutoFeatures:-enabled}"
+        "-Dwrap_mode=${mesonWrapMode:-nodownload}"
+        "${mesonFlags[@]}"
+    )
+
+    mesonFlags=("${crossMesonFlags+$crossMesonFlags }--buildtype=${mesonBuildType:-plain}" "${mesonFlags[@]}" "${mesonFlagsArray[@]}")
 
-    mesonFlags="${crossMesonFlags+$crossMesonFlags }--buildtype=${mesonBuildType:-plain} $mesonFlags"
+    echo "meson flags: ${mesonFlags[*]}"
 
-    echo "meson flags: $mesonFlags ${mesonFlagsArray[@]}"
+    meson setup build "${mesonFlags[@]}"
 
-    meson setup build $mesonFlags "${mesonFlagsArray[@]}"
     cd build
 
     if ! [[ -v enableParallelBuilding ]]; then
@@ -41,7 +49,7 @@ mesonConfigurePhase() {
 mesonCheckPhase() {
     runHook preCheck
 
-    local flagsArray=($mesonCheckFlags "${mesonCheckFlagsArray[@]}")
+    local flagsArray=("${mesonCheckFlags[@]}" "${mesonCheckFlagsArray[@]}")
 
     echoCmd 'check flags' "${flagsArray[@]}"
     meson test --no-rebuild "${flagsArray[@]}"
@@ -52,10 +60,10 @@ mesonCheckPhase() {
 mesonInstallPhase() {
     runHook preInstall
 
-    # shellcheck disable=SC2086
-    local flagsArray=($mesonInstallFlags "${mesonInstallFlagsArray[@]}")
+    local flagsArray=("${mesonInstallFlags[@]}" "${mesonInstallFlagsArray[@]}")
 
-    if [[ -n "$mesonInstallTags" ]]; then
+    if [ ${#mesonInstallTags[@]} -ne 0 ]; then
+        mesonInstallTags="${mesonInstallTags[*]}"
         flagsArray+=("--tags" "${mesonInstallTags// /,}")
     fi
 
@@ -65,7 +73,7 @@ mesonInstallPhase() {
     runHook postInstall
 }
 
-if [ -z "${dontUseMesonConfigure-}" -a -z "${configurePhase-}" ]; then
+if [ -z "${dontUseMesonConfigure-}" ] && [ -z "${configurePhase-}" ]; then
     setOutputFlags=
     configurePhase=mesonConfigurePhase
 fi
