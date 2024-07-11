From: "Scott Techau" <scott.techau@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Improve flag array handling in rust hooks
Date: Thu, 11 Jul 2024 18:22:30 +0000
Message-ID: <326365.patch.dd59535650a7@nixpkgs.nixlore.dev>
In-Reply-To: <326365@nixpkgs.nixlore.dev>
References: <326365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326365/commits/dd59535650a7324bb11442d102cbda90fc7aab83
X-GitHub-Login: scottbot95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../build-support/rust/hooks/cargo-build-hook.sh |  5 +++--
 .../build-support/rust/hooks/cargo-check-hook.sh | 16 ++++++++++------
 .../rust/hooks/cargo-nextest-hook.sh             | 16 ++++++++++------
 3 files changed, 23 insertions(+), 14 deletions(-)

diff --git a/pkgs/build-support/rust/hooks/cargo-build-hook.sh b/pkgs/build-support/rust/hooks/cargo-build-hook.sh
index 26dde914f22a..5fee11fbe1ad 100644
--- a/pkgs/build-support/rust/hooks/cargo-build-hook.sh
+++ b/pkgs/build-support/rust/hooks/cargo-build-hook.sh
@@ -1,4 +1,4 @@
-declare -a cargoBuildFlags
+declare -a cargoBuildFlagsArray
 
 cargoBuildHook() {
     echo "Executing cargoBuildHook"
@@ -43,7 +43,8 @@ cargoBuildHook() {
         ${cargoBuildProfileFlag} \
         ${cargoBuildNoDefaultFeaturesFlag} \
         ${cargoBuildFeaturesFlag} \
-        ${cargoBuildFlags}
+        ${cargoBuildFlags} \
+        ${cargoTestFlagsArray[@]}
     )
 
     if [ ! -z "${buildAndTestSubdir-}" ]; then
diff --git a/pkgs/build-support/rust/hooks/cargo-check-hook.sh b/pkgs/build-support/rust/hooks/cargo-check-hook.sh
index 96b87dbf15b4..4e5b24e743ca 100644
--- a/pkgs/build-support/rust/hooks/cargo-check-hook.sh
+++ b/pkgs/build-support/rust/hooks/cargo-check-hook.sh
@@ -1,5 +1,5 @@
-declare -a checkFlags
-declare -a cargoTestFlags
+declare -a checkFlagsArray
+declare -a cargoTestFlagsArray
 
 cargoCheckHook() {
     echo "Executing cargoCheckHook"
@@ -28,14 +28,18 @@ cargoCheckHook() {
         cargoCheckFeaturesFlag="--features=${cargoCheckFeatures// /,}"
     fi
 
-    argstr="${cargoCheckProfileFlag} ${cargoCheckNoDefaultFeaturesFlag} ${cargoCheckFeaturesFlag}
-        --target @rustHostPlatformSpec@ --offline ${cargoTestFlags}"
-
     (
         set -x
         cargo test \
               -j $NIX_BUILD_CORES \
-              ${argstr} -- \
+              ${cargoCheckProfileFlag} \
+              ${cargoCheckNoDefaultFeaturesFlag} \
+              ${cargoCheckFeaturesFlag} \
+              --target @rustHostPlatformSpec@ \
+              --offline \
+              ${cargoTestFlags} \
+              ${cargoTestFlagsArray+"${cargoTestFlagsArray[@]}"} \
+              -- \
               --test-threads=${threads} \
               ${checkFlags} \
               ${checkFlagsArray+"${checkFlagsArray[@]}"}
diff --git a/pkgs/build-support/rust/hooks/cargo-nextest-hook.sh b/pkgs/build-support/rust/hooks/cargo-nextest-hook.sh
index 16d32513a0d0..6b92f4091f75 100644
--- a/pkgs/build-support/rust/hooks/cargo-nextest-hook.sh
+++ b/pkgs/build-support/rust/hooks/cargo-nextest-hook.sh
@@ -1,5 +1,5 @@
-declare -a checkFlags
-declare -a cargoTestFlags
+declare -a checkFlagsArray
+declare -a cargoTestFlagsArray
 
 cargoNextestHook() {
     echo "Executing cargoNextestHook"
@@ -28,14 +28,18 @@ cargoNextestHook() {
         cargoCheckFeaturesFlag="--features=${cargoCheckFeatures// /,}"
     fi
 
-    argstr="${cargoCheckProfileFlag} ${cargoCheckNoDefaultFeaturesFlag} ${cargoCheckFeaturesFlag}
-        --target @rustHostPlatformSpec@ --offline ${cargoTestFlags}"
-
     (
         set -x
         cargo nextest run \
               -j ${threads} \
-              ${argstr} -- \
+              ${cargoCheckProfileFlag} \
+              ${cargoCheckNoDefaultFeaturesFlag} \
+              ${cargoCheckFeaturesFlag} \
+              --target @rustHostPlatformSpec@ \
+              --offline \
+              ${cargoTestFlags} \
+              ${cargoTestFlagsArray+"${cargoTestFlagsArray[@]}"} \
+              -- \
               ${checkFlags} \
               ${checkFlagsArray+"${checkFlagsArray[@]}"}
     )
