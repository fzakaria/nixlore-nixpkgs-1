From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] dotnetHook: rename phase functions Hook -> Phase
Date: Fri, 27 Jun 2025 13:46:53 +0000
Message-ID: <420536.patch.c8ae12c5319b@nixpkgs.nixlore.dev>
In-Reply-To: <420536@nixpkgs.nixlore.dev>
References: <420536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420536/commits/c8ae12c5319bcab12f4226ad3652f82c88047af9
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../build-dotnet-module/hook/dotnet-hook.sh   | 20 +++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/build-support/dotnet/build-dotnet-module/hook/dotnet-hook.sh b/pkgs/build-support/dotnet/build-dotnet-module/hook/dotnet-hook.sh
index ab1a760e3c75..38c07ea7ba10 100644
--- a/pkgs/build-support/dotnet/build-dotnet-module/hook/dotnet-hook.sh
+++ b/pkgs/build-support/dotnet/build-dotnet-module/hook/dotnet-hook.sh
@@ -1,4 +1,4 @@
-dotnetConfigureHook() {
+dotnetConfigurePhase() {
     echo "Executing dotnetConfigureHook"
 
     runHook preConfigure
@@ -74,10 +74,10 @@ dotnetConfigureHook() {
 }
 
 if [[ -z "${dontDotnetConfigure-}" && -z "${configurePhase-}" ]]; then
-    configurePhase=dotnetConfigureHook
+    configurePhase=dotnetConfigurePhase
 fi
 
-dotnetBuildHook() {
+dotnetBuildPhase() {
     echo "Executing dotnetBuildHook"
 
     runHook preBuild
@@ -166,10 +166,10 @@ dotnetBuildHook() {
 }
 
 if [[ -z ${dontDotnetBuild-} && -z ${buildPhase-} ]]; then
-    buildPhase=dotnetBuildHook
+    buildPhase=dotnetBuildPhase
 fi
 
-dotnetCheckHook() {
+dotnetCheckPhase() {
     echo "Executing dotnetCheckHook"
 
     runHook preCheck
@@ -248,7 +248,7 @@ dotnetCheckHook() {
 }
 
 if [[ -z "${dontDotnetCheck-}" && -z "${checkPhase-}" ]]; then
-    checkPhase=dotnetCheckHook
+    checkPhase=dotnetCheckPhase
 fi
 
 # For compatibility, convert makeWrapperArgs to an array unless we are using
@@ -316,7 +316,7 @@ dotnetFromEnv'
     echo "installed wrapper to "$2""
 }
 
-dotnetFixupHook() {
+dotnetFixupPhase() {
     local -r dotnetInstallPath="${dotnetInstallPath-$out/lib/$pname}"
 
     local executable executableBasename
@@ -350,10 +350,10 @@ dotnetFixupHook() {
 }
 
 if [[ -z "${dontFixup-}" && -z "${dontDotnetFixup-}" ]]; then
-    appendToVar preFixupPhases dotnetFixupHook
+    appendToVar preFixupPhases dotnetFixupPhase
 fi
 
-dotnetInstallHook() {
+dotnetInstallPhase() {
     echo "Executing dotnetInstallHook"
 
     runHook preInstall
@@ -465,5 +465,5 @@ dotnetInstallHook() {
 }
 
 if [[ -z "${dontDotnetInstall-}" && -z "${installPhase-}" ]]; then
-    installPhase=dotnetInstallHook
+    installPhase=dotnetInstallPhase
 fi
