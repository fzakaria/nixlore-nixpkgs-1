From: "purepani" <pani0028@umn.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] buildDotnetModule: Changes nugetSha256 in build-dotnet-module to lockfileSha256
Date: Mon, 27 May 2024 03:08:55 +0000
Message-ID: <314990.patch.02e7e1c80cfe@nixpkgs.nixlore.dev>
In-Reply-To: <314990@nixpkgs.nixlore.dev>
References: <314990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314990/commits/02e7e1c80cfeed3601e83ec329a3486f89456227
X-GitHub-Login: purepani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dotnet/build-dotnet-module/default.nix             |  6 +++---
 .../dotnet/build-dotnet-module/fetch-deps.nix          | 10 +++++-----
 pkgs/by-name/je/jellyfin/package.nix                   |  2 +-
 3 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/build-support/dotnet/build-dotnet-module/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
index 5f68f84bd3ef..c016604b0c3e 100644
--- a/pkgs/build-support/dotnet/build-dotnet-module/default.nix
+++ b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
@@ -70,7 +70,7 @@
 
 # The hash of the generated nix-based lockfile containing all Nuget dependencies. This depends on no floating version ranges being requested upstream, as we cannot deterministically fetch those.
 # If any floating version is requested, an error will be thrown. Note that this option is mutually exclusive with the `nugetDeps` attribute.
-, nugetSha256 ? null
+, lockfileSha256 ? null
 # Don't expose any Nuget source to `dotnet restore`.
 , dontSetNugetSource ? false
 
@@ -99,7 +99,7 @@
 , ... } @ args:
 
 assert projectFile == null -> throw "Defining the `projectFile` attribute is required. This is usually an `.csproj`, or `.sln` file.";
-assert (nugetDeps != null && nugetSha256 != null) -> throw "The attributes `nugetDeps` and 'nugetSha256' are mutually exclusive!";
+assert (nugetDeps != null && lockfileSha256 != null) -> throw "The attributes `nugetDeps` and 'lockfileSha256' are mutually exclusive!";
 
 let
   platforms =
@@ -118,7 +118,7 @@ let
   }) dotnetConfigureHook dotnetValidateLockfileHook dotnetBuildHook dotnetCheckHook dotnetInstallHook dotnetFixupHook;
 
   fetchImpureDeps = callPackage ./fetch-deps.nix {
-    inherit name meta dotnet-sdk nugetSha256 projectFile testProjectFile dotnetFlags dotnetRestoreFlags enableParallelBuilding dotnetValidateLockfileHook sdkExclusions;
+    inherit name meta dotnet-sdk lockfileSha256 projectFile testProjectFile dotnetFlags dotnetRestoreFlags enableParallelBuilding dotnetValidateLockfileHook sdkExclusions;
     src = srcOnly args;
   };
 
diff --git a/pkgs/build-support/dotnet/build-dotnet-module/fetch-deps.nix b/pkgs/build-support/dotnet/build-dotnet-module/fetch-deps.nix
index 9cf0da750643..1e4cb661ac11 100644
--- a/pkgs/build-support/dotnet/build-dotnet-module/fetch-deps.nix
+++ b/pkgs/build-support/dotnet/build-dotnet-module/fetch-deps.nix
@@ -2,7 +2,7 @@
 , buildDotnetModule
 , dotnetValidateLockfileHook
 , nuget-to-nix
-, nugetSha256
+, lockfileSha256
 
 , src
 , name
@@ -33,8 +33,8 @@ buildDotnetModule rec {
   impureEnvVars = lib.fetchers.proxyImpureEnvVars;
   outputHashAlgo = "sha256";
   outputHashMode = "flat";
-  outputHash = if (nugetSha256 != null)
-    then nugetSha256
+  outputHash = if (lockfileSha256 != null)
+    then lockfileSha256
     else ""; # This needs to be set for networking, an empty string prints the "empty hash found" warning
 
   preConfigure = ''
@@ -65,8 +65,8 @@ buildDotnetModule rec {
   '';
 
   # This is the last phase that runs before we error out about the hash being wrong
-  postFixup = lib.optionalString (nugetSha256 == null) ''
-    echo "Please set nugetSha256 to the hash below!"
+  postFixup = lib.optionalString (lockfileSha256 == null) ''
+    echo "Please set lockfileSha256 to the hash below!"
   '';
 
   meta = {
diff --git a/pkgs/by-name/je/jellyfin/package.nix b/pkgs/by-name/je/jellyfin/package.nix
index 129def611366..3a1b96f81d34 100644
--- a/pkgs/by-name/je/jellyfin/package.nix
+++ b/pkgs/by-name/je/jellyfin/package.nix
@@ -25,7 +25,7 @@ buildDotnetModule rec {
   propagatedBuildInputs = [ sqlite ];
 
   projectFile = "Jellyfin.Server/Jellyfin.Server.csproj";
-  nugetSha256 = "sha256-riWeRMwcn6D8wFpgQD02Cs7/RrP6Y99lM8bH6hM7lco=";
+  lockfileSha256 = "sha256-riWeRMwcn6D8wFpgQD02Cs7/RrP6Y99lM8bH6hM7lco=";
   executables = [ "jellyfin" ];
   runtimeDeps = [
     jellyfin-ffmpeg
