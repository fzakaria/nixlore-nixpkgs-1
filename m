From: "0thElement" <0thElement@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: msbuild & mono conflict
Date: Mon, 15 Apr 2024 13:55:39 +0000
Message-ID: <304285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304285
X-GitHub-Login: 0thElement
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Add both `pkgs.msbuild` and `pkgs.mono` packages to either home-manager or configuration.nix
2. Rebuild

### Build log
```
warning: Git tree '/etc/nixos' is dirty
building the system configuration...
warning: Git tree '/etc/nixos' is dirty
error: builder for '/nix/store/dgyvs5v7kaghi9vwahh5axwwmqixkja2-home-manager-path.drv' failed with exit code 2;
       last 2 log lines:
       > warning: different permissions in `/nix/store/zhxps9v1f167plah0n05a5fdba62im02-mono-6.12.0.182/lib/mono/msbuild/Current/bin/Roslyn/Microsoft.CodeAnalysis.CSharp.Scripting.dll' and `/nix/store/dfpy63ypf3khrwlb6xqqbniq2chxdsxv-msbuild-16.10.1+xamarinxplat.2021.05.26.14.00/lib/mono/msbuild/Current/bin/Roslyn/Microsoft.CodeAnalysis.CSharp.Scripting.dll': 0555 <-> 0444 at /nix/store/4pfvy69rn2823i4r95pbc2c2g4dy0zki-builder.pl line 103.
       > error: collision between `/nix/store/dfpy63ypf3khrwlb6xqqbniq2chxdsxv-msbuild-16.10.1+xamarinxplat.2021.05.26.14.00/lib/mono/msbuild/Current/bin/Roslyn/Microsoft.CodeAnalysis.CSharp.Scripting.dll' and `/nix/store/zhxps9v1f167plah0n05a5fdba62im02-mono-6.12.0.182/lib/mono/msbuild/Current/bin/Roslyn/Microsoft.CodeAnalysis.CSharp.Scripting.dll'
       For full logs, run 'nix log /nix/store/dgyvs5v7kaghi9vwahh5axwwmqixkja2-home-manager-path.drv'.
error: 1 dependencies of derivation '/nix/store/59qzlqy7vgjhrnaad3ysa5j7glyk8qdd-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/l329g3whjiv1mn4zdc4pp4i06hbl7jcj-unit-home-manager-zeroth.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ismla5d0an7qf46g68ayf95fq7zq3i7b-system-units.drv' failed to build
error: 1 dependencies of derivation '/nix/store/sc13fm1lxg9grp8502j3daxkllcym23i-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wn1cnkzyhf4nyz9swz25gsp1b5h8wx29-nixos-system-nixos-24.05.20240410.1042fd8.drv' failed to build
```
### Additional context

I need both packages in order to setup Omnisharp to work on VS Code. Mono does not come bundled with MSBuild which Omnisharp complained about.

Interestingly, adding msbuild to home-manager but mono to configuration.nix or the other way around does not cause this error, but this doesn't resolve my use case (Omnisharp could not detect msbuild in this case).

### Notify maintainers

Mono:
@thoughtpolice
@obadz
@vrthra

MSBuild:
@jiridanek

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.26, NixOS, 24.05 (Uakari), 24.05.20240410.1042fd8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/r1g09wfd968168f6drdl7agfaf3msik4-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/304285
