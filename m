From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildDotnetModule: Cannot build ILAsm projects: Package runtime.linux-x64.microsoft.netcore.ilasm\x.x.x was not restored
Date: Fri, 03 Jan 2025 23:54:03 +0000
Message-ID: <370754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370754
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

`buildDotnetModule` cannot be used to build ILAsm projects.

## Steps To Reproduce
```nix
{
  lib,
  fetchFromGitHub,
  buildDotnetModule,
} :

let
  pname = "il-hello-world";
  version = "0-unstable-2025-01-03";
in
buildDotnetModule {
  inherit pname version;
  src = fetchFromGitHub {
    owner = "UlyssesZh";
    repo = "dotnet-il-hello-world";
    rev = "e42f14be1ecfcf19d8e52681e8efc20ad11cb912";
    hash = "sha256-EVh1wUVYyogh+lXa9Y5O1U5TbSW+ph+YXpnBDvZ0dIQ=";
  };
  nugetDeps = ./deps.json;
  meta = {
    platforms = lib.platforms.unix;
    license = lib.licenses.mit;
    mainProgram = "HelloWorld";
  };
}
```
```
il-hello-world> Running phase: unpackPhase
il-hello-world> unpacking source archive /nix/store/92m9mr1jay6zsf7izg2wnq8dcm34xdlv-source
il-hello-world> source root is source
il-hello-world> Running phase: patchPhase
il-hello-world> Running phase: configureNuget
il-hello-world> The template "NuGet Config" was created successfully.
il-hello-world> Processing post-creation actions...
il-hello-world> Running phase: updateAutotoolsGnuConfigScriptsPhase
il-hello-world> Running phase: configurePhase
il-hello-world> Executing dotnetConfigureHook
il-hello-world>   Determining projects to restore...
il-hello-world>   Restored /build/source/HelloWorld/HelloWorld.ilproj (in 176 ms).
il-hello-world> Finished dotnetConfigureHook
il-hello-world> Running phase: buildPhase
il-hello-world> Executing dotnetBuildHook
il-hello-world> /build/nuget.ruQP8r/fallback/microsoft.net.sdk.il/6.0.0/targets/Microsoft.NET.Sdk.IL.targets(72,5): error : Package runtime.linux-x64.microsoft.netcore.ilasm\6.0.0 was not restored [/build/source/HelloWorld/HelloWorld.ilproj]
il-hello-world> Build FAILED.
il-hello-world> /build/nuget.ruQP8r/fallback/microsoft.net.sdk.il/6.0.0/targets/Microsoft.NET.Sdk.IL.targets(72,5): error : Package runtime.linux-x64.microsoft.netcore.ilasm\6.0.0 was not restored [/build/source/HelloWorld/HelloWorld.ilproj]
il-hello-world>     0 Warning(s)
il-hello-world>     1 Error(s)
il-hello-world> Time Elapsed 00:00:00.47
```
## Expected behavior

Builds.

## Screenshots

## Additional context

## Metadata

## Notify maintainers

@NixOS/dotnet

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/370754
