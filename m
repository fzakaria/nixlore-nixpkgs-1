From: "purepani" <pani0028@umn.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] buildDotnetModule: Makes build time lockfile generation functional
Date: Mon, 27 May 2024 03:08:53 +0000
Message-ID: <314990.patch.5a573fbe06ca@nixpkgs.nixlore.dev>
In-Reply-To: <314990@nixpkgs.nixlore.dev>
References: <314990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314990/commits/5a573fbe06caede87b6c13c3646c75ebcf33e202
X-GitHub-Login: purepani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/dotnet/build-dotnet-module/default.nix  | 4 ++--
 .../dotnet/build-dotnet-module/fetch-deps.nix              | 7 +++++--
 .../dotnet/build-dotnet-module/hooks/default.nix           | 4 ++--
 .../dotnet/build-dotnet-module/hooks/dotnet-build-hook.sh  | 1 +
 .../build-dotnet-module/hooks/dotnet-configure-hook.sh     | 3 +--
 pkgs/development/compilers/dotnet/build-dotnet.nix         | 1 +
 6 files changed, 12 insertions(+), 8 deletions(-)

diff --git a/pkgs/build-support/dotnet/build-dotnet-module/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
index 00e02acb69f2..5f68f84bd3ef 100644
--- a/pkgs/build-support/dotnet/build-dotnet-module/default.nix
+++ b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
@@ -89,7 +89,7 @@
   # Whether to use an alternative wrapper, that executes the application DLL using the dotnet runtime from the user environment. `dotnet-runtime` is provided as a default in case no .NET is installed
   # This is useful for .NET tools and applications that may need to run under different .NET runtimes
 , useDotnetFromEnv ? false
-  # Whether to explicitly enable UseAppHost when building. This is redundant if useDotnetFromEnv is enabledz
+  # Whether to explicitly enable UseAppHost when building. This is redundant if useDotnetFromEnv is enabled.
 , useAppHost ? true
   # The dotnet SDK to use.
 , dotnet-sdk ? dotnetCorePackages.sdk_6_0
@@ -107,7 +107,7 @@ let
     then lib.intersectLists args.meta.platforms dotnet-sdk.meta.platforms
     else dotnet-sdk.meta.platforms;
   # Nuget packages provided by the SDK, these get excluded from the generated lockfile
-  sdkExclusions = writeText "${dotnet-sdk.name}-exclusions" (lib.concatStringsSep "\n" (dotnet-sdk.passthru.packages { fetchNuGet = attrs: attrs.pname; }));
+  sdkExclusions = writeText "${dotnet-sdk.name}-exclusions" (lib.concatStringsSep "\n" (dotnet-sdk.passthru.packages_list { fetchNuGet = attrs: attrs.pname; }));
 
   inherit (callPackage ./hooks {
     inherit dotnet-sdk disabledTests nuget-source dotnet-runtime runtimeDeps buildType dontSetNugetSource;
diff --git a/pkgs/build-support/dotnet/build-dotnet-module/fetch-deps.nix b/pkgs/build-support/dotnet/build-dotnet-module/fetch-deps.nix
index b7a2822e5e45..9cf0da750643 100644
--- a/pkgs/build-support/dotnet/build-dotnet-module/fetch-deps.nix
+++ b/pkgs/build-support/dotnet/build-dotnet-module/fetch-deps.nix
@@ -21,7 +21,10 @@ buildDotnetModule rec {
 
   inherit src dotnet-sdk projectFile testProjectFile dotnetFlags dotnetRestoreFlags enableParallelBuilding;
 
-  nativeBuildInputs = [ dotnetValidateLockfileHook ];
+  nativeBuildInputs = [
+    dotnetValidateLockfileHook
+    (nuget-to-nix.override {inherit dotnet-sdk;})
+    ];
 
   generateLockfile = true;
   dontSetNugetSource = true;
@@ -47,7 +50,7 @@ buildDotnetModule rec {
 
     NUGET_DEPS="$HOME/deps.nix"
     echo "Writing lockfile..."
-    ${nuget-to-nix}/bin/nuget-to-nix "$HOME/nuget-pkgs" "${sdkExclusions}" > "$NUGET_DEPS"
+    nuget-to-nix "$HOME/nuget-pkgs" "${sdkExclusions}" > "$NUGET_DEPS"
 
     runHook postBuild
   '';
diff --git a/pkgs/build-support/dotnet/build-dotnet-module/hooks/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/hooks/default.nix
index eea5b1cc6f46..fc2bd40c38b7 100644
--- a/pkgs/build-support/dotnet/build-dotnet-module/hooks/default.nix
+++ b/pkgs/build-support/dotnet/build-dotnet-module/hooks/default.nix
@@ -26,7 +26,7 @@ in
   dotnetConfigureHook = makeSetupHook
     {
       name = "dotnet-configure-hook";
-      deps = [ dotnet-sdk ];
+      propagatedBuildInputs = [ dotnet-sdk ];
       substitutions = {
         nugetSource = lib.optional (!dontSetNugetSource) nuget-source;
         dynamicLinker = "${stdenv.cc}/nix-support/dynamic-linker";
@@ -45,7 +45,7 @@ in
   dotnetValidateLockfileHook =  makeSetupHook
     {
       name = "dotnet-validate-lockfile-hook";
-      deps = [ jq ];
+      propagatedBuildInputs = [ jq ];
     } ./dotnet-validate-lockfile.sh;
 
   dotnetBuildHook = makeSetupHook
diff --git a/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-build-hook.sh b/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-build-hook.sh
index 798109291f92..590ff683eaa6 100644
--- a/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-build-hook.sh
+++ b/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-build-hook.sh
@@ -46,6 +46,7 @@ dotnetBuildHook() {
             -p:BuildInParallel=$parallelBuildFlag \
             -p:ContinuousIntegrationBuild=true \
             -p:Deterministic=true \
+            -p:UseAppHost=true \
             --configuration "@buildType@" \
             --no-restore \
             ${versionFlags[@]} \
diff --git a/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-configure-hook.sh b/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-configure-hook.sh
index 90822cb51e15..e051add5be75 100644
--- a/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-configure-hook.sh
+++ b/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-configure-hook.sh
@@ -28,7 +28,6 @@ dotnetConfigureHook() {
             -p:ContinuousIntegrationBuild=true \
             -p:Deterministic=true \
             --runtime "@runtimeId@" \
-            --source "@nugetSource@/lib" \
             ${nugetSourceFlag-} \
             ${lockfileFlag-} \
             ${parallelFlag-} \
@@ -55,7 +54,7 @@ EOF
     find -name paket.dependencies -exec sed -i 's+source .*+source @nugetSource@/lib+g' {} \;
     find -name paket.lock -exec sed -i 's+remote:.*+remote: @nugetSource@/lib+g' {} \;
 
-    dotnet tool restore --add-source "@nugetSource@/lib"
+    #dotnet tool restore --add-source "@nugetSource@/lib"
 
     (( "${#projectFile[@]}" == 0 )) && dotnetRestore
 
diff --git a/pkgs/development/compilers/dotnet/build-dotnet.nix b/pkgs/development/compilers/dotnet/build-dotnet.nix
index 11ece5397166..5a3d6e6fa302 100644
--- a/pkgs/development/compilers/dotnet/build-dotnet.nix
+++ b/pkgs/development/compilers/dotnet/build-dotnet.nix
@@ -136,6 +136,7 @@ mkCommon type rec {
 
   passthru = {
     inherit icu;
+    packages_list = packages;
   } // lib.optionalAttrs (type == "sdk") {
     packages = mkNugetDeps {
       name = "${pname}-${version}-deps";
