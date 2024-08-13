From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rust: WIP improve composiability when the other builder defines a phase
Date: Tue, 13 Aug 2024 21:07:06 +0000
Message-ID: <334476.patch.f2cff9a4f162@nixpkgs.nixlore.dev>
In-Reply-To: <334476@nixpkgs.nixlore.dev>
References: <334476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334476/commits/f2cff9a4f1627b069ccf8866c12b222b71679aeb
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, if the other builder defines a phase, Rust hooks do
nothing, which is not desirable.  With this patch applied, if the
other builder defines a phase, Rust hooks will use pre hoooks instead.

TODO: maybe also change the other 3 hooks
---
 .../rust/hooks/cargo-build-hook.sh            | 20 ++++++++++++------
 .../rust/hooks/cargo-check-hook.sh            | 16 ++++++++++----
 .../rust/hooks/cargo-install-hook.sh          | 21 +++++++++++++------
 3 files changed, 41 insertions(+), 16 deletions(-)

diff --git a/pkgs/build-support/rust/hooks/cargo-build-hook.sh b/pkgs/build-support/rust/hooks/cargo-build-hook.sh
index 26dde914f22a..b538cd040c85 100644
--- a/pkgs/build-support/rust/hooks/cargo-build-hook.sh
+++ b/pkgs/build-support/rust/hooks/cargo-build-hook.sh
@@ -3,8 +3,6 @@ declare -a cargoBuildFlags
 cargoBuildHook() {
     echo "Executing cargoBuildHook"
 
-    runHook preBuild
-
     # Let stdenv handle stripping, for consistency and to not break
     # separateDebugInfo.
     export "CARGO_PROFILE_${cargoBuildType@U}_STRIP"=false
@@ -50,11 +48,21 @@ cargoBuildHook() {
         popd
     fi
 
-    runHook postBuild
-
     echo "Finished cargoBuildHook"
 }
 
-if [ -z "${dontCargoBuild-}" ] && [ -z "${buildPhase-}" ]; then
-  buildPhase=cargoBuildHook
+cargoBuildPhase() {
+    runHook preBuild
+
+    cargoBuildHook
+
+    runHook postBuild
+}
+
+if [ -z "${dontCargoBuild-}" ]; then
+    if [ -z "${buildPhase-}" ]; then
+        buildPhase=cargoBuildPhase
+    else
+        preBuildHooks+=(cargoBuildHook)
+    fi
 fi
diff --git a/pkgs/build-support/rust/hooks/cargo-check-hook.sh b/pkgs/build-support/rust/hooks/cargo-check-hook.sh
index 96b87dbf15b4..2e06978531e2 100644
--- a/pkgs/build-support/rust/hooks/cargo-check-hook.sh
+++ b/pkgs/build-support/rust/hooks/cargo-check-hook.sh
@@ -4,8 +4,6 @@ declare -a cargoTestFlags
 cargoCheckHook() {
     echo "Executing cargoCheckHook"
 
-    runHook preCheck
-
     if [[ -n "${buildAndTestSubdir-}" ]]; then
         pushd "${buildAndTestSubdir}"
     fi
@@ -46,10 +44,20 @@ cargoCheckHook() {
     fi
 
     echo "Finished cargoCheckHook"
+}
+
+cargoCheckPhase() {
+    runHook preCheck
+
+    cargoCheckHook
 
     runHook postCheck
 }
 
-if [ -z "${dontCargoCheck-}" ] && [ -z "${checkPhase-}" ]; then
-  checkPhase=cargoCheckHook
+if [ -z "${dontCargoCheck-}" ]; then
+    if [ -z "${checkPhase-}" ]; then
+        checkPhase=cargoCheckPhase
+    else
+        preCheckHooks+=(cargoCheckHook)
+    fi
 fi
diff --git a/pkgs/build-support/rust/hooks/cargo-install-hook.sh b/pkgs/build-support/rust/hooks/cargo-install-hook.sh
index 24a6e6fa9eb3..49d6ff349a68 100644
--- a/pkgs/build-support/rust/hooks/cargo-install-hook.sh
+++ b/pkgs/build-support/rust/hooks/cargo-install-hook.sh
@@ -17,8 +17,6 @@ cargoInstallPostBuildHook() {
 cargoInstallHook() {
     echo "Executing cargoInstallHook"
 
-    runHook preInstall
-
     # rename the output dir to a architecture independent one
 
     releaseDir=target/@targetSubdirectory@/$cargoBuildType
@@ -37,13 +35,24 @@ cargoInstallHook() {
       -regex ".*\.\(so.[0-9.]+\|so\|a\|dylib\)" \
       -print0 | xargs -r -0 cp -t $out/lib
     rmdir --ignore-fail-on-non-empty $out/lib $out/bin
-    runHook postInstall
 
     echo "Finished cargoInstallHook"
 }
 
+cargoInstallPhase() {
+    runHook preInstall
+
+    cargoInstallHook
+
+    runHook postInstall
+}
+
 
-if [ -z "${dontCargoInstall-}" ] && [ -z "${installPhase-}" ]; then
-  installPhase=cargoInstallHook
-  postBuildHooks+=(cargoInstallPostBuildHook)
+if [ -z "${dontCargoInstall-}" ]; then
+    if [ -z "${installPhase-}" ]; then
+        installPhase=cargoInstallPhase
+    else
+        preInstallHooks+=(cargoInstallHook)
+    fi
+    postBuildHooks+=(cargoInstallPostBuildHook)
 fi
