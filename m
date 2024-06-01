From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ninja: add verbose flag
Date: Sat, 01 Jun 2024 03:43:58 +0000
Message-ID: <316327.patch.aaa0dc6e2fcd@nixpkgs.nixlore.dev>
In-Reply-To: <316327@nixpkgs.nixlore.dev>
References: <316327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316327/commits/aaa0dc6e2fcd521d7d7d50385beca4dcdb4fd425
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, update the documentation.
---
 doc/hooks/ninja.section.md          | 45 +++++++++++++++++++++++++++--
 pkgs/by-name/ni/ninja/setup-hook.sh | 27 +++++++++++++++--
 2 files changed, 67 insertions(+), 5 deletions(-)

diff --git a/doc/hooks/ninja.section.md b/doc/hooks/ninja.section.md
index bbc948108804..227d5bc0e7ba 100644
--- a/doc/hooks/ninja.section.md
+++ b/doc/hooks/ninja.section.md
@@ -1,5 +1,46 @@
 # ninja {#ninja}
 
-Overrides the build, install, and check phase to run ninja instead of make. You can disable this behavior with the `dontUseNinjaBuild`, `dontUseNinjaInstall`, and `dontUseNinjaCheck`, respectively. Parallel building is enabled by default in Ninja.
+[Ninja](https://ninja-build.org/) is a small build system with focused on speed.
 
-Note that if the [Meson setup hook](#meson) is also active, Ninja's install and check phases will be disabled in favor of Meson's.
+In nixpkgs, `ninja` comes with a hook that overrides the default build, install,
+and check phases.
+
+Note that if the [Meson setup hook](#meson) is also active, Meson install and
+check phases will take precedence over Ninja ones.
+
+## Variables controlling ninja hook {#ninja-variables-controlling}
+
+### Exclusive Variables {#ninja-exclusive-variables}
+
+The variables below are exclusive of `ninja` hook.
+
+#### `ninjaEnableVerboseOutput` {#ninja-enable-verbose-output}
+
+Adds `--verbose` to Ninja invocations, effectively showing the complete command
+line of each command invoked by Ninja.
+
+#### `ninjaFlags` {#ninja-flags}
+
+Controls the flags passed to ninja tool during build, install and check phases.
+
+#### `dontUseNinjaBuild` {#dont-use-ninja-build}
+
+When set to true, don't use the predefined `ninjaBuildPhase`.
+
+#### `dontUseNinjaInstall` {#dont-use-ninja-install}
+
+When set to true, don't use the predefined `ninjaInstallPhase`.
+
+#### `dontUseNinjaCheck` {#dont-use-ninja-check}
+
+When set to true, don't use the predefined `ninjaCheckPhase`.
+
+### Honored variables {#ninja-honored-variables}
+
+The following variables commonly used by `stdenv.mkDerivation` are honored by
+`ninja` hook.
+
+- `enableParallelBuilding`
+- `enableParallelInstalling`
+- `checkTarget`
+- `installTargets`
diff --git a/pkgs/by-name/ni/ninja/setup-hook.sh b/pkgs/by-name/ni/ninja/setup-hook.sh
index 7fa5e4675f39..f61a6ed47649 100644
--- a/pkgs/by-name/ni/ninja/setup-hook.sh
+++ b/pkgs/by-name/ni/ninja/setup-hook.sh
@@ -3,12 +3,19 @@ ninjaBuildPhase() {
 
     local buildCores=1
 
+    local verboseFlag=""
+
+    if [ "${ninjaEnableVerboseOutput:-0}" ]; then
+        verboseFlag="--verbose"
+    fi
+
     # Parallel building is enabled by default.
-    if [ "${enableParallelBuilding-1}" ]; then
+    if [ "${enableParallelBuilding:-1}" ]; then
         buildCores="$NIX_BUILD_CORES"
     fi
 
     local flagsArray=(
+        $verboseFlag
         -j$buildCores
         $ninjaFlags "${ninjaFlagsArray[@]}"
     )
@@ -22,6 +29,12 @@ ninjaBuildPhase() {
 ninjaCheckPhase() {
     runHook preCheck
 
+    local verboseFlag=""
+
+    if [ "${ninjaEnableVerboseOutput:-0}" ]; then
+        verboseFlag="--verbose"
+    fi
+
     if [ -z "${checkTarget:-}" ]; then
         if ninja -t query test >/dev/null 2>&1; then
             checkTarget=test
@@ -33,11 +46,12 @@ ninjaCheckPhase() {
     else
         local buildCores=1
 
-        if [ "${enableParallelChecking-1}" ]; then
+        if [ "${enableParallelChecking:-1}" ]; then
             buildCores="$NIX_BUILD_CORES"
         fi
 
         local flagsArray=(
+            $verboseFlag
             -j$buildCores
             $ninjaFlags "${ninjaFlagsArray[@]}"
             $checkTarget
@@ -55,13 +69,20 @@ ninjaInstallPhase() {
 
     local buildCores=1
 
+    local verboseFlag=""
+
+    if [ "${ninjaEnableVerboseOutput:-1}" ]; then
+        verboseFlag="--verbose"
+    fi
+
     # Parallel building is enabled by default.
-    if [ "${enableParallelInstalling-1}" ]; then
+    if [ "${enableParallelInstalling:-1}" ]; then
         buildCores="$NIX_BUILD_CORES"
     fi
 
     # shellcheck disable=SC2086
     local flagsArray=(
+        $verboseFlag
         -j$buildCores
         $ninjaFlags "${ninjaFlagsArray[@]}"
         ${installTargets:-install}
