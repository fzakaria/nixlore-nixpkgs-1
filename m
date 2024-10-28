From: "ashhhleyyy" <ashhhleyyy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildDotnetModule: cannot build projects using blazor webassembly
Date: Mon, 28 Oct 2024 13:54:02 +0000
Message-ID: <351892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351892
X-GitHub-Login: ashhhleyyy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
[`dotnet-build-hook.sh`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-build-hook.sh#L30-L34) and [`dotnet-install-hook.sh`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-install-hook.sh#L23-L30) both set either `-p:SelfContained=[true|false]` or `--[no-]self-contained` based on the value of [`selfContainedBuild`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/dotnet/build-dotnet-module/default.nix#L78) passed to `buildDotnetModule`. However, when attempting to package applications such as [Iceshrimp.NET](https://iceshrimp.dev/iceshrimp/Iceshrimp.NET), which make use of Blazor WASM for their frontend, this flag causes build failures with the following error:
```
/build/nuget.TrS7Ah/fallback/microsoft.net.sdk.webassembly.pack/8.0.10/build/Microsoft.NET.Sdk.WebAssembly.Browser.targets(228,5): error WASM0005: Unable to resolve WebAssembly runtime pack version [/build/source/Iceshrimp.Frontend/Iceshrimp.Frontend.csproj]
```
Building directly (outside of nix) with `dotnet build Iceshrimp.Backend/Iceshrimp.Backend.csproj --configuration Release --runtime linux-x64 -p:SelfContained=false` causes the build to fail, however removing the `-p:SelfContained=false` flag allows the build to succeed. I also found the same issue described elsewhere, with the same fix: https://stackoverflow.com/a/78294977

### Steps To Reproduce

Attempt to build the following package on nixpkgs master or unstable:
```nix
{ lib
, makeSetupHook
, buildDotnetModule
, fetchFromGitea

, dotnetCorePackages
}:

buildDotnetModule {
  pname = "iceshrimp.net";
  version = "2024.1-beta3.patch1";
  src = fetchFromGitea {
    domain = "iceshrimp.dev";
    owner = "iceshrimp";
    repo = "Iceshrimp.NET";
    rev = "90a6b06410ab2fe7d7b5e738c9b95795cc09b382";
    hash = "sha256-XPVO9mLrnpiQPAy8LT35SVd3+RC9IenS8vCdQqoupJw=";
  };

  nugetDeps = ./deps.nix;
  projectFile = "Iceshrimp.Backend/Iceshrimp.Backend.csproj";

  nativeBuildInputs = [];
  dotnetBuildFlags = [];
  useAppHost = false;

  dotnet-sdk = dotnetCorePackages.sdk_8_0;
  dotnet-runtime = dotnetCorePackages.aspnetcore_8_0;
}
```
([deps.nix](https://gist.github.com/ashhhleyyy/a9c2d909b6f81c62328ff5e48a1c1ebe))
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/yphhsvcxk51pm1chg4nirr1jyg1xfzzc-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: configureNuget
@nix { "action": "setPhase", "phase": "configureNuget" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Executing dotnetConfigureHook
  Determining projects to restore...
  Restored /build/source/Iceshrimp.Parsing/Iceshrimp.Parsing.fsproj (in 345 ms).
  Restored /build/source/Iceshrimp.Shared/Iceshrimp.Shared.csproj (in 345 ms).
  Restored /build/source/Iceshrimp.Frontend/Iceshrimp.Frontend.csproj (in 550 ms).
  Restored /build/source/Iceshrimp.Backend/Iceshrimp.Backend.csproj (in 1.2 sec).
Finished dotnetConfigureHook
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing dotnetBuildHook
  Iceshrimp.Shared -> /build/source/Iceshrimp.Shared/bin/Release/net8.0/Iceshrimp.Shared.dll
  Iceshrimp.Parsing -> /build/source/Iceshrimp.Parsing/bin/Release/net8.0/Iceshrimp.Parsing.dll
/build/nuget.TrS7Ah/fallback/microsoft.net.sdk.webassembly.pack/8.0.10/build/Microsoft.NET.Sdk.WebAssembly.Browser.targets(228,5): error WASM0005: Unable to resolve WebAssembly runtime pack version [/build/source/Iceshrimp.Frontend/Iceshrimp.Frontend.csproj]

Build FAILED.

/build/nuget.TrS7Ah/fallback/microsoft.net.sdk.webassembly.pack/8.0.10/build/Microsoft.NET.Sdk.WebAssembly.Browser.targets(228,5): error WASM0005: Unable to resolve WebAssembly runtime pack version [/build/source/Iceshrimp.Frontend/Iceshrimp.Frontend.csproj]
    0 Warning(s)
    1 Error(s)

Time Elapsed 00:00:10.12
```
Applying the following patch to nixpkgs master allows the build to succeed, though I am not sure how to test if this breaks other packages (which is why I made an issue first):
```diff
diff --git a/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-build-hook.sh b/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-build-hook.sh
index 08dbc41d01..2a52cf3005 100644
--- a/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-build-hook.sh
+++ b/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-build-hook.sh
@@ -29,8 +29,6 @@ dotnetBuildHook() {
 
     if [[ -n ${dotnetSelfContainedBuild-} ]]; then
         dotnetBuildFlagsArray+=("-p:SelfContained=true")
-    else
-        dotnetBuildFlagsArray+=("-p:SelfContained=false")
     fi
 
     if [[ -n ${dotnetUseAppHost-} ]]; then
diff --git a/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-install-hook.sh b/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-install-hook.sh
index 7b008a26d1..e3dd8e8eb6 100644
--- a/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-install-hook.sh
+++ b/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-install-hook.sh
@@ -23,7 +23,6 @@ dotnetInstallHook() {
     if [[ -n ${dotnetSelfContainedBuild-} ]]; then
         dotnetInstallFlagsArray+=("--self-contained")
     else
-        dotnetInstallFlagsArray+=("--no-self-contained")
         # https://learn.microsoft.com/en-us/dotnet/core/deploying/trimming/trim-self-contained
         # Trimming is only available for self-contained build, so force disable it here
         dotnetInstallFlagsArray+=("-p:PublishTrimmed=false")
```
### Expected behavior

A way to not pass the `-p:SelfContained=` and `--[no-]self-contained` to `dotnet build` and `dotnet publish`, as even setting the value to false still appears to trigger different behaviour.

### Notify maintainers

@corngood (I think?)

### Metadata

Not sure if this is useful, but:
```
fetching path input 'path:/nix/store/lsy6c2f9alj2gkjj36h754kk63x6701l-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.58, NixOS, 24.11 (Vicuna), 24.11.20241023.2768c7d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/ash/.config/nix/nix.conf:/nix/store/n7zrz0bpqqspxbvxyci1zhx7ynh5wmkn-plasma-workspace-6.2.2/etc/xdg/nix/nix.conf:/nix/store/riqaqhx77vmv0n1jfvsnik9f4rfyxgyi-kglobalacceld-6.2.2/etc/xdg/nix/nix.conf:/nix/store/f9gcaixyi3ycrf33qdwdz9vvhl88hmx7-baloo-6.7.0/etc/xdg/nix/nix.conf:/home/ash/.config/kdedefaults/nix/nix.conf:/nix/store/n7zrz0bpqqspxbvxyci1zhx7ynh5wmkn-plasma-workspace-6.2.2/etc/xdg/nix/nix.conf:/nix/store/riqaqhx77vmv0n1jfvsnik9f4rfyxgyi-kglobalacceld-6.2.2/etc/xdg/nix/nix.conf:/nix/store/f9gcaixyi3ycrf33qdwdz9vvhl88hmx7-baloo-6.7.0/etc/xdg/nix/nix.conf:/nix/store/n7zrz0bpqqspxbvxyci1zhx7ynh5wmkn-plasma-workspace-6.2.2/etc/xdg/nix/nix.conf:/nix/store/riqaqhx77vmv0n1jfvsnik9f4rfyxgyi-kglobalacceld-6.2.2/etc/xdg/nix/nix.conf:/nix/store/f9gcaixyi3ycrf33qdwdz9vvhl88hmx7-baloo-6.7.0/etc/xdg/nix/nix.conf:/home/ash/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/ash/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/ash/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/ash/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/ash/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/8d722ax42hlc588vkxiw8g94qn50iajp-lix-2.91.1/share`
 - nixpkgs: `/nix/store/lsy6c2f9alj2gkjj36h754kk63x6701l-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/351892
