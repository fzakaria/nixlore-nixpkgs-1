From: "zspher" <zspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: error NU1301 on dotnet restore on nixpkgs `ad57eef4ef0659193044870c731987a6df5cf56b`
Date: Sat, 01 Jun 2024 09:30:52 +0000
Message-ID: <316374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316374
X-GitHub-Login: zspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
on nixpkgs commit `ad57eef4ef0659193044870c731987a6df5cf56b` running `dotnet restore` on a dotnet project with a nuget dependency results in
```
error NU1301: Unable to load the service index for source https://api.nuget.org/v3/index.json
warning NU1900: Error occurred while getting package vulnerability data: Request headers must contain only ASCII characters.
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. `mkdir c-sharp-test && cd c-sharp-test`
2. `dotnet new install Avalonia.Templates`
3. `dotnet new avalonia.mvvm`
4. `dotnet restore`

### Expected behavior
the `avalonia.mvvm`  template is loaded

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
when running in nixpkgs commit `5710852ba686cc1fd0d3b8e22b3117d43ba374c2` this does not happen

`rm ~/.local/share/NuGet/http-cache -rf && rm ~/.local/share/dotnet/.nuget/*` to have a clean dotnet cache

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.32, NixOS, 24.11 (Vicuña), 24.11.20240529.ad57eef`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/qgbn0imyridkb9527v6gnv6z3jzzprb9-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/316374
