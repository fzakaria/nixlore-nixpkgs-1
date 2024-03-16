From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildDotnetModule doesn't support paths with spaces in them.
Date: Sat, 16 Mar 2024 17:37:00 +0000
Message-ID: <296467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296467
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
It looks like the current builder doesn't support space characters being present in paths.

I found this issue when trying to package https://github.com/Jessecar96/SteamDesktopAuthenticator
(package request: https://github.com/NixOS/nixpkgs/issues/296345)

Note: It turns out the project still uses .NET Framework, so this will not be able to be packaged using .NET, however, the issue still exists nevertheless

I could fix the `fetch-deps` script by changing the array declarations to use `lib.escapeShellArgs` instead of `toString`
```
declare -a projectFiles=( ${lib.escapeShellArgs (lib.toList projectFile)} )
declare -a testProjectFiles=( ${lib.escapeShellArgs (lib.toList testProjectFile)} )
```
and using `IFS=""` when iterating through arrays

However, because the actual setup-hooks only have direct access to env-vars, they can't use this fixed-up version of the `projectFile` list.

#### Possible solution:
The escaped list could be passed down to the hooks just like `nuget-source`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Try to build a dotnet package with a `.csproj` file which has a space in its path
2. Get an error saying that the project file does not exist

### Notify maintainers
@corngood @mdarocha @IvarWithoutBones

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.21, NixOS, 24.05 (Uakari), 24.05.20240313.4008381`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `""`
 - nixpkgs: `/nix/store/lqxyz6w393bxkgrlfwqazjh663cjpc3w-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/296467
