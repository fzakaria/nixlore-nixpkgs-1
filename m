From: "KSJ2000" <KSJ2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: versionCheckHook: doesn't work on xnec2c
Date: Wed, 12 Feb 2025 09:04:48 +0000
Message-ID: <381406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381406
X-GitHub-Login: KSJ2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

I tried adding `versionCheckHook` to https://github.com/NixOS/nixpkgs/pull/381218, but it gives the following error:
```bash
checking for references to /build/ in /nix/store/rp1d3ypxw30vmkf4hwfq06i9slzpr2vk-xnec2c-4.4.16...
gzipping man pages under /nix/store/rp1d3ypxw30vmkf4hwfq06i9slzpr2vk-xnec2c-4.4.16/share/man/
patching script interpreter paths in /nix/store/rp1d3ypxw30vmkf4hwfq06i9slzpr2vk-xnec2c-4.4.16
stripping (with command strip and flags -S -p) in  /nix/store/rp1d3ypxw30vmkf4hwfq06i9slzpr2vk-xnec2c-4.4.16/bin
Running phase: installCheckPhase
Executing versionCheckPhase
Did not find version 4.4.16 in the output of the command /nix/store/rp1d3ypxw30vmkf4hwfq06i9slzpr2vk-xnec2c-4.4.16/bin/xnec2c --version

(xnec2c:3019): Gtk-WARNING **: 08:42:05.713: cannot open display: 
error: builder for '/nix/store/fb9l4qd175flhphhnaixwkr13ad9q5zq-xnec2c-4.4.16.drv' failed with exit code 2;
```
But the package definitely has a version:
```
$ /nix/store/ri7ydh4zqz035x4zwnlm4i4jdqzsvfm2-xnec2c-4.4.16/bin/xnec2c --version
xnec2c 4.4.16
```

### Steps to reproduce

Add 
```
  nativeInstallCheckInputs = [ versionCheckHook ];
  doInstallCheck = true;
  versionCheckProgramArg = "--version";
```
to [xnec2c](https://github.com/NixOS/nixpkgs/blob/nixos-24.11/pkgs/by-name/xn/xnec2c/package.nix) and try to build the package

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.75, NixOS, 24.11 (Vicuna), 24.11.20250206.f5a32fa`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1`
 - channels(root): `""`
 - nixpkgs: `/nix/store/5bni29qxcvbqygs8asgzd7gf5vvrs6ay-source`

### Notify maintainers

@doronbehar 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/381406
