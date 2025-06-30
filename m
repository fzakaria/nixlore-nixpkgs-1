From: "Kile-Asmussen" <Kile-Asmussen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: scarab: Missing dependency on bc
Date: Mon, 30 Jun 2025 15:17:57 +0000
Message-ID: <421274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421274
X-GitHub-Login: Kile-Asmussen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

When run outside of a GNOME desktop environment, without an X FreeType DPI setting available, the launcher script will attempt to use the `bc` command line tool to do some calculations.

This fails if `bc` is not installed.

This is the line of code in question: https://github.com/NixOS/nixpkgs/blob/767e5148be0c2c9715b2c911947fbafe38ca643e/pkgs/by-name/sc/scarab/scaling-settings.bash#L17

Solution: include dependency on `bc`.

### Steps to reproduce

Have a system running without `bc` installed through any means.

Run `Scarab` in a terminal.

### Expected behaviour

Scarab should open.

### Screenshots

_No response_

### Relevant log output

```console
Attempting to get GNOME desktop interface scaling factor
Unset invalid scaling value
Attempting to get scaling factor from X FreeType DPI setting
/nix/store/lsklnlj2kmcczzavq17g22jgg3c1arxp-scaling-settings.bash: line 17: bc: command not found
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.32, NixOS, 25.05 (Warbler), 25.05.20250606.70c74b0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-23.05.20230910.4c8cf44"`
 - nixpkgs: `/nix/store/x1lsj3bnjq6n909mjsnr6maf632bg41m-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/421274
