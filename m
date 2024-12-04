From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] scarab: .NET 6 -> 8
Date: Wed, 04 Dec 2024 15:19:05 +0000
Message-ID: <361251.rc1869767464@nixpkgs.nixlore.dev>
In-Reply-To: <361251.rc1869507209@nixpkgs.nixlore.dev>
References: <361251@nixpkgs.nixlore.dev> <361251.rc1869507209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361251#discussion_r1869767464
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scarab/package.nix b/pkgs/by-name/sc/scarab/package.nix
> @@ -15,21 +15,20 @@ buildDotnetModule rec {
> [...]
>  
> -  preConfigureNuGet = ''
> -    # This should really be in the upstream nuget.config
> -    dotnet nuget add source https://api.nuget.org/v3/index.json \
> -      -n nuget.org --configfile NuGet.Config
> +  postPatch = ''
> +    substituteInPlace Scarab/Scarab.csproj Scarab.Tests/Scarab.Tests.csproj \
> +      --replace-fail 'net6.0' 'net8.0'

That's what I tried initially but it didn't work, any idea why?

Full diff
```diff
diff --git a/pkgs/by-name/sc/scarab/package.nix b/pkgs/by-name/sc/scarab/package.nix
index dac80b14f84f..f3f973ab977e 100644
--- a/pkgs/by-name/sc/scarab/package.nix
+++ b/pkgs/by-name/sc/scarab/package.nix
@@ -25,11 +25,7 @@ buildDotnetModule rec {
   projectFile = "Scarab/Scarab.csproj";
   testProjectFile = "Scarab.Tests/Scarab.Tests.csproj";
   executables = [ "Scarab" ];
-
-  postPatch = ''
-    substituteInPlace Scarab/Scarab.csproj Scarab.Tests/Scarab.Tests.csproj \
-      --replace-fail 'net6.0' 'net8.0'
-  '';
+  dotnetFlags = [ "-p:TargetFramework=net8.0" ];

   runtimeDeps = [
     bc
```
Build log
```
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing dotnetBuildHook
  Scarab -> /build/source/Scarab/bin/Release/net8.0/linux-arm64/
Scarab.dll

Build succeeded.
    0 Warning(s)
    0 Error(s)

Time Elapsed 00:00:58.47
/nix/store/xdvhnm1rqgswk208ydl86i7gvac4q6cp-dotnet-sdk-8.0.404/s
hare/dotnet/sdk/8.0.404/Sdks/Microsoft.NET.Sdk/targets/Microsoft
.PackageDependencyResolution.targets(266,5): error NETSDK1005: A
ssets file '/build/source/Scarab/obj/project.assets.json' doesn'
t have a target for 'net6.0'. Ensure that restore has run and th
at you have included 'net6.0' in the TargetFrameworks for your p
roject. [/build/source/Scarab/Scarab.csproj]

Build FAILED.

/nix/store/xdvhnm1rqgswk208ydl86i7gvac4q6cp-dotnet-sdk-8.0.404/s
hare/dotnet/sdk/8.0.404/Sdks/Microsoft.NET.Sdk/targets/Microsoft
.PackageDependencyResolution.targets(266,5): error NETSDK1005: A
ssets file '/build/source/Scarab/obj/project.assets.json' doesn'
t have a target for 'net6.0'. Ensure that restore has run and th
at you have included 'net6.0' in the TargetFrameworks for your p
roject. [/build/source/Scarab/Scarab.csproj]
    0 Warning(s)
    1 Error(s)

Time Elapsed 00:00:07.14
```
