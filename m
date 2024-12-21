From: "lostmsu" <lostmsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `dotnet run` does not work without FHS with SDK 9 and net8.0 target
Date: Sat, 21 Dec 2024 06:30:31 +0000
Message-ID: <367026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367026
X-GitHub-Login: lostmsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

This is an experience issue. One can install .NET SDK 9 + .NET 8 runtime, but an attempt to run a .NET 8 project using `dotnet run` without first entering FHS environment will fail with
```
Could not start dynamically linked executable: /home/USERNAME/Projects/PROJ/bin/Debug/net8.0/PROJ
NixOS cannot run dynamically linked executables intended for generic
linux environments out of the box. For more information, see:
https://nix.dev/permalink/stub-ld
```
## Steps To Reproduce

Steps to reproduce the behavior:

1.
```nix
(with dotnetCorePackages; combinePackages [
  dotnet_9.sdk
  dotnet_8.aspnetcore
])
```
2. Clone https://github.com/davidbitterlich/AvalonStudio.TerminalEmulator.git (or create a new console project, anything really)
3. Enter the directory
4. `dotnet run`

## Expected behavior

Should run. It runs OK if `<TargetFramework>` is changed to `net9.0`.

## Screenshots

## Additional context

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.11, NixOS, 24.11 (Vicuna), 24.11.711542.b47fd6fa00c6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"home-manager-24.11.tar.gz, nixos-24.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

## Notify maintainers

@corngood

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/367026
