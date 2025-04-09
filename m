From: "mrfelton" <mrfelton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dotnetCorePackages.sdk_9_0_2xx: dotnet from nix unstable can't be started from VSCode (libhostfxr.dylib not valid for use in process)
Date: Wed, 09 Apr 2025 13:57:42 +0000
Message-ID: <397383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397383
X-GitHub-Login: mrfelton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

When using `pkgs-unstable.dotnetCorePackages.sdk_9_0_2xx` .NET fails to run from within VS Code's C# devkit.

The stable version `pkgs.dotnetCorePackages.sdk_9_0_1xx` does not have this problem. Although the unstable version `pkgs-unstable.dotnetCorePackages.sdk_9_0_1xx` does.

So, as far as I can tell the issue is installing from `unstable` vs installing from `stable` as the dotnet 901 works fine from stable, but the unstable 901 version has the same issue as the 902 unstable version.

### Steps to reproduce

Start up VS code and review log out from C# devkit,.

### Expected behaviour

dotnet should run without issues, like it does in the current stable version

### Screenshots

_No response_

### Relevant log output
```console
Starting Spawn .NET server...
Using legacy dotnet resolution.
Starting opening a solution...
Starting processing the solution file "/Users/tom/workspace/zap-middleware/src/ZapMiddleware.sln" in Dev Kit server...
Using preinstalled .NET runtime at "/nix/store/6m518vbbbmgndmm6ysqs4x2kbvlxhnfn-dotnet-sdk-9.0.202/share/dotnet/dotnet" to load Dev Kit processes.
Found installed dotnet location "/nix/store/6m518vbbbmgndmm6ysqs4x2kbvlxhnfn-dotnet-sdk-9.0.202/share/dotnet/dotnet" to load projects.
.NET server STDERR: Failed to load /nix/store/6m518vbbbmgndmm6ysqs4x2kbvlxhnfn-dotnet-sdk-9.0.202/share/dotnet/host/fxr/9.0.3/libhostfxr.dylib, error: dlopen(/nix/store/6m518vbbbmgndmm6ysqs4x2kbvlxhnfn-dotnet-sdk-9.0.202/share/dotnet/host/fxr/9.0.3/libhostfxr.dylib, 0x0001): tried: '/nix/store/6m518vbbbmgndmm6ysqs4x2kbvlxhnfn-dotnet-sdk-9.0.202/share/dotnet/host/fxr/9.0.3/libhostfxr.dylib' (code signature in <33744D02-D181-3A86-AF58-99BC0AFB59CE> '/nix/store/6m518vbbbmgndmm6ysqs4x2kbvlxhnfn-dotnet-sdk-9.0.202/share/dotnet/host/fxr/9.0.3/libhostfxr.dylib' not valid for use in process: mapping process and mapped file (non-platform) have different Team IDs), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/6m518vbbbmgndmm6ysqs4x2kbvlxhnfn-dotnet-sdk-9.0.202/share/dotnet/host/fxr/9.0.3/libhostfxr.dylib' (no such file), '/nix/store/6m518vbbbmgndmm6ysqs4x2kbvlxhnfn-dotnet-sdk-9.0.202/share/dotnet/host/fxr/9.0.3/libhostfxr.dylib' (code signature in <33744D02-D181-3A86-AF58-99BC0AFB59CE> '/nix/store/6m518vbbbmgndmm6ysqs4x2kbvlxhnfn-dotnet-sdk-9.0.202/share/dotnet/host/fxr/9.0.3/libhostfxr.dylib' not valid for use in process: mapping process and mapped file (non-platform) have different Team IDs)
The library libhostfxr.dylib was found, but loading it from /nix/store/6m518vbbbmgndmm6ysqs4x2kbvlxhnfn-dotnet-sdk-9.0.202/share/dotnet/host/fxr/9.0.3/libhostfxr.dylib failed
  - Installing .NET prerequisites might help resolve this problem.
     https://go.microsoft.com/fwlink/?linkid=2063366

.NET server exited with 130
```
### Additional context

I'm using devenv to manage my nix environment. Dotnet is installed using their dotnet language provider. See https://github.com/cachix/devenv/blob/main/src/modules/languages/dotnet.nix

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.3.0, macOS 15.3.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.9`
 - nixpkgs: `/nix/store/dz79hkzhfjqv80a8sp43ldndgsc8fan4-source`

### Are you using nix-darwin?

No, I am not using nix-darwin.

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/397383
