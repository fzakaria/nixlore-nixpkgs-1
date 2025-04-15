From: "honzakostejn" <honzakostejn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode-extensions.ms-dotnettools.csharp: debugging does not start in vscode for dotnet console application
Date: Tue, 15 Apr 2025 21:09:28 +0000
Message-ID: <398984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398984
X-GitHub-Login: honzakostejn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

As per [vscode docs' debugging page](https://code.visualstudio.com/docs/csharp/debugging#_debug-with-f5) it's expected that the debugger attaches to the dotnet proces once built and user can hit breakpoints in the IDE.

The dotnet console application is successfully built, but the debugging session in vscode never starts.

I believe the issue is in this package, since going back to the revision [c792c60b8a97daa7efe41a6e4954497ae410e0c1](https://lazamar.co.uk/nix-versions/?package=vscode-extension-ms-dotnettools-csharp&version=2.39.29&fullName=vscode-extension-ms-dotnettools-csharp-2.39.29&keyName=vscode-extensions.ms-dotnettools.csharp&revision=c792c60b8a97daa7efe41a6e4954497ae410e0c1&channel=nixpkgs-unstable#instructions) of this package solves the issue. The rest of my flake stays the same.

### Steps to reproduce

I've created a quick flake to reproduce the issue.

1. Clone this [repository](https://github.com/honzakostejn/vscode-extensions.ms-dotnettools.csharp) locally.
2. cd to the repo.
3. run nix develop
4. start debugging in vscode.

The repo contains `README.md` with all the steps explained in detail.

### Expected behaviour

After a successful build, the debugging session starts and the developer can hit breakpoints and inspect variables.

### Screenshots

_No response_

### Relevant log output

```console
.NET SDK:
 Version:           9.0.203
 Commit:            dc7acfa194
 Workload version:  9.0.200-manifests.9df47798
 MSBuild version:   17.13.20+a4ef1e90f

Runtime Environment:
 OS Name:     nixos
 OS Version:  25.05
 OS Platform: Linux
 RID:         linux-x64
 Base Path:   /nix/store/m3fmfc9cq4q4fp2xfdmmn0xr184wdf89-dotnet-sdk-9.0.203/share/dotnet/sdk/9.0.203/

.NET workloads installed:
There are no installed workloads to display.
Configured to use loose manifests when installing new manifests.

Host:
  Version:      9.0.4
  Architecture: x64
  Commit:       b7deac6d42

.NET SDKs installed:
  8.0.311 [/nix/store/kicbxmvlz1a34rbgxkq7iq9qhkzmbmgv-dotnet-combined/share/dotnet/sdk]
  9.0.203 [/nix/store/kicbxmvlz1a34rbgxkq7iq9qhkzmbmgv-dotnet-combined/share/dotnet/sdk]

.NET runtimes installed:
  Microsoft.AspNetCore.App 8.0.15 [/nix/store/kicbxmvlz1a34rbgxkq7iq9qhkzmbmgv-dotnet-combined/share/dotnet/shared/Microsoft.AspNetCore.App]
  Microsoft.AspNetCore.App 9.0.4 [/nix/store/kicbxmvlz1a34rbgxkq7iq9qhkzmbmgv-dotnet-combined/share/dotnet/shared/Microsoft.AspNetCore.App]
  Microsoft.NETCore.App 8.0.15 [/nix/store/kicbxmvlz1a34rbgxkq7iq9qhkzmbmgv-dotnet-combined/share/dotnet/shared/Microsoft.NETCore.App]
  Microsoft.NETCore.App 9.0.4 [/nix/store/kicbxmvlz1a34rbgxkq7iq9qhkzmbmgv-dotnet-combined/share/dotnet/shared/Microsoft.NETCore.App]

Other architectures found:
  None

Environment variables:
  DOTNET_ROOT       [/nix/store/vjvc1mk2r40i6lsxa7phy8jwv73wpsz9-dotnet-wrapped-combined/share/dotnet]

global.json file:
  Not found

Learn more:
  https://aka.ms/dotnet/info

Download .NET:
  https://aka.ms/dotnet/download
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.17, NixOS, 25.05 (Warbler), 25.05.20250303.ba487db`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source`

### Notify maintainers

@GGG-KILLER 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/398984
