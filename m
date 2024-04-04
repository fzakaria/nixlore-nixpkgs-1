From: "tmuehlbacher" <tmuehlbacher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `-Wno-incompatible-function-pointer-types` is used 523 times in fwupd dev environment
Date: Thu, 04 Apr 2024 16:34:29 +0000
Message-ID: <301592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301592
X-GitHub-Login: tmuehlbacher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The dev environment for fwupd contains an inexplicably high number of the same compiler flags, causing an extreme amount of compiler warnings if using `meson setup build && ninja -C build` inside of it.

### Steps To Reproduce
Steps to reproduce the behavior:
```shell
$ nix print-dev-env nixpkgs#fwupd | grep -o -- '-Wno-incompatible-function-pointer-types' | wc -l
523
```
To see flood of compiler messages:
```shell
$ nix-shell '<nixpkgs>' -A fwupd
$ eval "${unpackPhase:-unpackPhase}"
$ cd $sourceRoot
$ eval "${patchPhase:-patchPhase}"
$ meson setup --prefix $out $mesonFlags build
$ ninja -C build
```
### Expected behavior

I think that `$NIX_CFLAGS_COMPILE` should not contain duplicate items. I have honestly no clue how this happens from looking at the fwupd package in nixpkgs.

### Notify maintainers

@r-vdp

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.2, NixOS, 24.05 (Uakari), 24.05.20240403.7781caa`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/301592
