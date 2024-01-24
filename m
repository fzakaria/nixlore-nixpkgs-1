From: "smkuehnhold" <smkuehnhold@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildDotnetModule seems to break when specifying the projectFile and setting packNupkg=true?
Date: Wed, 24 Jan 2024 08:23:54 +0000
Message-ID: <283430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283430
X-GitHub-Login: smkuehnhold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

(Disclaimer: Not sure if this is actually a bug)

I've run into an issue where `buildDotnetModule` will fail if `packNupkg=true` and `projectFile` is set to something. More specifically, it seems to fail in the install phase with an error that looks like `/build/library/bin/Release/net7.0/<Name>.dll ' to be packed was not found on disk`.

Running the build interactively seems to show the issue: The `<Name>.dll` it is looking for is nested slightly more deeply in the file-hierarchy. Instead of `bin/Release/net7.0/<Name>.dll `, it looks like `bin/Release/net7.0/<Target>/<Name>.dll` where \<Target\> is linux-x64 on my system.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Copy [this example](https://github.com/NixOS/nixpkgs/tree/nixos-23.11/pkgs/test/dotnet/project-references) from `nixpkgs/pkgs/test/dotnet`
2. Modify `project-references/default.nix` so it looks like this:
```nix
# Tests the `projectReferences = [ ... ];` feature of buildDotnetModule.
# The `library` derivation exposes a .nupkg, which is then consumed by the `application` derivation.
# https://nixos.org/manual/nixpkgs/unstable/index.html#packaging-a-dotnet-application

{ lib
, dotnet-sdk_7
, buildDotnetModule
, runCommand
}:

let
  dotnet-sdk = dotnet-sdk_7;
  nugetDeps = ./nuget-deps.nix;

  # Specify the TargetFramework via an environment variable so that we don't
  # have to update the .csproj files when updating dotnet-sdk
  TargetFramework = "net${lib.versions.majorMinor (lib.getVersion dotnet-sdk)}";

  library = buildDotnetModule {
    name = "project-references-test-library";
    src = ./library;

    # Specify the project file relative to src
    projectFile = "./Library.csproj";

    inherit nugetDeps dotnet-sdk TargetFramework;

    packNupkg = true;
  };

  application = buildDotnetModule {
    name = "project-references-test-application";
    src = ./application;

    projectFile = "./Application.csproj";

    inherit nugetDeps dotnet-sdk TargetFramework;

    projectReferences = [ library ];
  };
in application
```
3. Build project-references
```console
nix repl
pkgs = import <nixpkgs> {}
:b (pkgs.callPackage ./project-references {})

builder for ... failed with exit code 1;
...
```
### Expected behavior

I'm not super familiar with the .NET ecosystem, but I expect to be able to set `packNupkg=true` while also specifying the `projectFile`.

At the very least, [the documentation](https://nixos.org/manual/nixpkgs/stable/#packaging-a-dotnet-application) doesn't seem to indicate that this should be a problem?

### Additional context

Why am I trying to do this? I'm trying to package [Librum-Server](https://github.com/Librum-Reader/Librum-Server).

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.69, NixOS, 23.11 (Tapir), 23.11.20240105.c1be43e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

---
GitHub: https://github.com/NixOS/nixpkgs/issues/283430
