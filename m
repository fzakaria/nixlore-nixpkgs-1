From: "foo-dogsquared" <foo-dogsquared@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/guix: fix user activation script
Date: Fri, 08 Dec 2023 12:18:45 +0000
Message-ID: <272893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272893
X-GitHub-Login: foo-dogsquared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Can't believe I missed this but better to fix this now than later. This should fix errors for linking different profiles once they're setup properly like what is shown with the following error.
```Console
❯ bash -x /nix/store/v65pmjnz507rbrqaxkh3l25x2d039vkn-unit-script-nixos-activation-start/bin/nixos-activation-start
+ set -e
+ unset PATH
+ for i in /nix/store/bblyj5b3ii8n6v4ra0nb37cmi3lf8rz9-coreutils-9.3 /nix/store/rx2wig5yhpbwhnqxdy4z7qivj9ln7fab-gnugrep-3.11 /nix/store/l974pi8a5yqjrjlzmg6apk0jwjv81yqw-findutils-4.9.0 /nix/store/gwsk1v8pkyd8ds1gpjhv6wl95rcxfpwd-getent-glibc-2.38-27 /nix/store/cx01qk0qyylvkgisbwc7d3pk8sliccgh-glibc-2.38-27-bin /nix/store/9gp61969lhj6flfyrbhfxmf4mgnxlbcf-shadow-4.14.1 /nix/store/5xjkyf24mb3pk3xkglxzqyww601d1lgk-net-tools-2.10 /nix/store/wijccjzl2g8knym08ixzbhqp06p8d2ck-util-linux-2.39.2-bin
+ PATH=:/nix/store/bblyj5b3ii8n6v4ra0nb37cmi3lf8rz9-coreutils-9.3/bin:/nix/store/bblyj5b3ii8n6v4ra0nb37cmi3lf8rz9-coreutils-9.3/sbin
+ for i in /nix/store/bblyj5b3ii8n6v4ra0nb37cmi3lf8rz9-coreutils-9.3 /nix/store/rx2wig5yhpbwhnqxdy4z7qivj9ln7fab-gnugrep-3.11 /nix/store/l974pi8a5yqjrjlzmg6apk0jwjv81yqw-findutils-4.9.0 /nix/store/gwsk1v8pkyd8ds1gpjhv6wl95rcxfpwd-getent-glibc-2.38-27 /nix/store/cx01qk0qyylvkgisbwc7d3pk8sliccgh-glibc-2.38-27-bin /nix/store/9gp61969lhj6flfyrbhfxmf4mgnxlbcf-shadow-4.14.1 /nix/store/5xjkyf24mb3pk3xkglxzqyww601d1lgk-net-tools-2.10 /nix/store/wijccjzl2g8knym08ixzbhqp06p8d2ck-util-linux-2.39.2-bin
+ PATH=:/nix/store/bblyj5b3ii8n6v4ra0nb37cmi3lf8rz9-coreutils-9.3/bin:/nix/store/bblyj5b3ii8n6v4ra0nb37cmi3lf8rz9-coreutils-9.3/sbin:/nix/store/rx2wig5yhpbwhnqxdy4z7qivj9ln7fab-gnugrep-3.11/bin:/nix/store/rx2wig5yhpbwhnqxdy4z7qivj9ln7fab-gnugrep-3.11/sbin
+ for i in /nix/store/bblyj5b3ii8n6v4ra0nb37cmi3lf8rz9-coreutils-9.3 /nix/store/rx2wig5yhpbwhnqxdy4z7qivj9ln7fab-gnugrep-3.11 /nix/store/l974pi8a5yqjrjlzmg6apk0jwjv81yqw-findutils-4.9.0 /nix/store/gwsk1v8pkyd8ds1gpjhv6wl95rcxfpwd-getent-glibc-2.38-27 /nix/store/cx01qk0qyylvkgisbwc7d3pk8sliccgh-glibc-2.38-27-bin /nix/store/9gp61969lhj6flfyrbhfxmf4mgnxlbcf-shadow-4.14.1 /nix/store/5xjkyf24mb3pk3xkglxzqyww601d1lgk-net-tools-2.10 /nix/store/wijccjzl2g8knym08ixzbhqp06p8d2ck-util-linux-2.39.2-bin
+ PATH=:/nix/store/bblyj5b3ii8n6v4ra0nb37cmi3lf8rz9-coreutils-9.3/bin:/nix/store/bblyj5b3ii8n6v4ra0nb37cmi3lf8rz9-coreutils-9.3/sbin:/nix/store/rx2wig5yhpbwhnqxdy4z7qivj9ln7fab-gnugrep-3.11/bin:/nix/store/rx2wig5yhpbwhnqxdy4z7qivj9ln7fab-gnugrep-3.11/sbin:/nix/store/l974pi8a5yqjrjlzmg6apk0jwjv81yqw-findutils-4.9.0/bin:/nix/store/l974pi8a5yqjrjlzmg6apk0jwjv81yqw-findutils-4.9.0/sbin
+ for i in /nix/store/bblyj5b3ii8n6v4ra0nb37cmi3lf8rz9-coreutils-9.3 /nix/store/rx2wig5yhpbwhnqxdy4z7qivj9ln7fab-gnugrep-3.11 /nix/store/l974pi8a5yqjrjlzmg6apk0jwjv81yqw-findutils-4.9.0 /nix/store/gwsk1v8pkyd8ds1gpjhv6wl95rcxfpwd-getent-glibc-2.38-27 /nix/store/cx01qk0qyylvkgisbwc7d3pk8sliccgh-glibc-2.38-27-bin /nix/store/9gp61969lhj6flfyrbhfxmf4mgnxlbcf-shadow-4.14.1 /nix/store/5xjkyf24mb3pk3xkglxzqyww601d1lgk-net-tools-2.10 /nix/store/wijccjzl2g8knym08ixzbhqp06p8d2ck-util-linux-2.39.2-bin
+ PATH=:/nix/store/bblyj5b3ii8n6v4ra0nb37cmi3lf8rz9-coreutils-9.3/bin:/nix/store/bblyj5b3ii8n6v4ra0nb37cmi3lf8rz9-coreutils-9.3/sbin:/nix/store/rx2wig5yhpbwhnqxdy4z7qivj9ln7fab-gnugrep-3.11/bin:/nix/store/rx2wig5yhpbwhnqxdy4z7qivj9ln7fab-gnugrep-3.11/sbin:/nix/store/l974pi8a5yqjrjlzmg6apk0jwjv81yqw-findutils-4.9.0/bin:/nix/store/l974pi8a5yqjrjlzmg6apk0jwjv81yqw-findutils-4.9.0/sbin:/nix/store/gwsk1v8pkyd8ds1gpjhv6wl95rcxfpwd-getent-glibc-2.38-27/bin:/nix/store/gwsk1v8pkyd8ds1gpjhv6wl95rcxfpwd-getent-glibc-2.38-27/sbin
+ for i in /nix/store/bblyj5b3ii8n6v4ra0nb37cmi3lf8rz9-coreutils-9.3 /nix/store/rx2wig5yhpbwhnqxdy4z7qivj9ln7fab-gnugrep-3.11 /nix/store/l974pi8a5yqjrjlzmg6apk0jwjv81yqw-findutils-4.9.0 /nix/store/gwsk1v8pkyd8ds1gpjhv6wl95rcxfpwd-getent-glibc-2.38-27 /nix/store/cx01qk0qyylvkgisbwc7d3pk8sliccgh-glibc-2.38-27-bin /nix/store/9gp61969lhj6flfyrbhfxmf4mgnxlbcf-shadow-4.14.1 /nix/store/5xjkyf24mb3pk3xkglxzqyww601d1lgk-net-tools-2.10 /nix/store/wijccjzl2g8knym08ixzbhqp06p8d2ck-util-linux-2.39.2-bin
+ PATH=:/nix/store/bblyj5b3ii8n6v4ra0nb37cmi3lf8rz9-coreutils-9.3/bin:/nix/store/bblyj5b3ii8n6v4ra0nb37cmi3lf8rz9-coreutils-9.3/sbin:/nix/store/rx2wig5yhpbwhnqxdy4z7qivj9ln7fab-gnugrep-3.11/bin:/nix/store/rx2wig5yhpbwhnqxdy4z7qivj9ln7fab-gnugrep-3.11/sbin:/nix/store/l974pi8a5yqjrjlzmg6apk0jwjv81yqw-findutils-4.9.0/bin:/nix/store/l974pi8a5yqjrjlzmg6apk0jwjv81yqw-findutils-4.9.0/sbin:/nix/store/gwsk1v8pkyd8ds1gpjhv6wl95rcxfpwd-getent-glibc-2.38-27/bin:/nix/store/gwsk1v8pkyd8ds1gpjhv6wl95rcxfpwd-getent-glibc-2.38-27/sbin:/nix/store/cx01qk0qyylvkgisbwc7d3pk8sliccgh-glibc-2.38-27-bin/bin:/nix/store/cx01qk0qyylvkgisbwc7d3pk8sliccgh-glibc-2.38-27-bin/sbin
+ for i in /nix/store/bblyj5b3ii8n6v4ra0nb37cmi3lf8rz9-coreutils-9.3 /nix/store/rx2wig5yhpbwhnqxdy4z7qivj9ln7fab-gnugrep-3.11 /nix/store/l974pi8a5yqjrjlzmg6apk0jwjv81yqw-findutils-4.9.0 /nix/store/gwsk1v8pkyd8ds1gpjhv6wl95rcxfpwd-getent-glibc-2.38-27 /nix/store/cx01qk0qyylvkgisbwc7d3pk8sliccgh-glibc-2.38-27-bin /nix/store/9gp61969lhj6flfyrbhfxmf4mgnxlbcf-shadow-4.14.1 /nix/store/5xjkyf24mb3pk3xkglxzqyww601d1lgk-net-tools-2.10 /nix/store/wijccjzl2g8knym08ixzbhqp06p8d2ck-util-linux-2.39.2-bin
+ PATH=:/nix/store/bblyj5b3ii8n6v4ra0nb37cmi3lf8rz9-coreutils-9.3/bin:/nix/store/bblyj5b3ii8n6v4ra0nb37cmi3lf8rz9-coreutils-9.3/sbin:/nix/store/rx2wig5yhpbwhnqxdy4z7qivj9ln7fab-gnugrep-3.11/bin:/nix/store/rx2wig5yhpbwhnqxdy4z7qivj9ln7fab-gnugrep-3.11/sbin:/nix/store/l974pi8a5yqjrjlzmg6apk0jwjv81yqw-findutils-4.9.0/bin:/nix/store/l974pi8a5yqjrjlzmg6apk0jwjv81yqw-findutils-4.9.0/sbin:/nix/store/gwsk1v8pkyd8ds1gpjhv6wl95rcxfpwd-getent-glibc-2.38-27/bin:/nix/store/gwsk1v8pkyd8ds1gpjhv6wl95rcxfpwd-getent-glibc-2.38-27/sbin:/nix/store/cx01qk0qyylvkgisbwc7d3pk8sliccgh-glibc-2.38-27-bin/bin:/nix/store/cx01qk0qyylvkgisbwc7d3pk8sliccgh-glibc-2.38-27-bin/sbin:/nix/store/9gp61969lhj6flfyrbhfxmf4mgnxlbcf-shadow-4.14.1/bin:/nix/store/9gp61969lhj6flfyrbhfxmf4mgnxlbcf-shadow-4.14.1/sbin
+ for i in /nix/store/bblyj5b3ii8n6v4ra0nb37cmi3lf8rz9-coreutils-9.3 /nix/store/rx2wig5yhpbwhnqxdy4z7qivj9ln7fab-gnugrep-3.11 /nix/store/l974pi8a5yqjrjlzmg6apk0jwjv81yqw-findutils-4.9.0 /nix/store/gwsk1v8pkyd8ds1gpjhv6wl95rcxfpwd-getent-glibc-2.38-27 /nix/store/cx01qk0qyylvkgisbwc7d3pk8sliccgh-glibc-2.38-27-bin /nix/store/9gp61969lhj6flfyrbhfxmf4mgnxlbcf-shadow-4.14.1 /nix/store/5xjkyf24mb3pk3xkglxzqyww601d1lgk-net-tools-2.10 /nix/store/wijccjzl2g8knym08ixzbhqp06p8d2ck-util-linux-2.39.2-bin
+ PATH=:/nix/store/bblyj5b3ii8n6v4ra0nb37cmi3lf8rz9-coreutils-9.3/bin:/nix/store/bblyj5b3ii8n6v4ra0nb37cmi3lf8rz9-coreutils-9.3/sbin:/nix/store/rx2wig5yhpbwhnqxdy4z7qivj9ln7fab-gnugrep-3.11/bin:/nix/store/rx2wig5yhpbwhnqxdy4z7qivj9ln7fab-gnugrep-3.11/sbin:/nix/store/l974pi8a5yqjrjlzmg6apk0jwjv81yqw-findutils-4.9.0/bin:/nix/store/l974pi8a5yqjrjlzmg6apk0jwjv81yqw-findutils-4.9.0/sbin:/nix/store/gwsk1v8pkyd8ds1gpjhv6wl95rcxfpwd-getent-glibc-2.38-27/bin:/nix/store/gwsk1v8pkyd8ds1gpjhv6wl95rcxfpwd-getent-glibc-2.38-27/sbin:/nix/store/cx01qk0qyylvkgisbwc7d3pk8sliccgh-glibc-2.38-27-bin/bin:/nix/store/cx01qk0qyylvkgisbwc7d3pk8sliccgh-glibc-2.38-27-bin/sbin:/nix/store/9gp61969lhj6flfyrbhfxmf4mgnxlbcf-shadow-4.14.1/bin:/nix/store/9gp61969lhj6flfyrbhfxmf4mgnxlbcf-shadow-4.14.1/sbin:/nix/store/5xjkyf24mb3pk3xkglxzqyww601d1lgk-net-tools-2.10/bin:/nix/store/5xjkyf24mb3pk3xkglxzqyww601d1lgk-net-tools-2.10/sbin
+ for i in /nix/store/bblyj5b3ii8n6v4ra0nb37cmi3lf8rz9-coreutils-9.3 /nix/store/rx2wig5yhpbwhnqxdy4z7qivj9ln7fab-gnugrep-3.11 /nix/store/l974pi8a5yqjrjlzmg6apk0jwjv81yqw-findutils-4.9.0 /nix/store/gwsk1v8pkyd8ds1gpjhv6wl95rcxfpwd-getent-glibc-2.38-27 /nix/store/cx01qk0qyylvkgisbwc7d3pk8sliccgh-glibc-2.38-27-bin /nix/store/9gp61969lhj6flfyrbhfxmf4mgnxlbcf-shadow-4.14.1 /nix/store/5xjkyf24mb3pk3xkglxzqyww601d1lgk-net-tools-2.10 /nix/store/wijccjzl2g8knym08ixzbhqp06p8d2ck-util-linux-2.39.2-bin
+ PATH=:/nix/store/bblyj5b3ii8n6v4ra0nb37cmi3lf8rz9-coreutils-9.3/bin:/nix/store/bblyj5b3ii8n6v4ra0nb37cmi3lf8rz9-coreutils-9.3/sbin:/nix/store/rx2wig5yhpbwhnqxdy4z7qivj9ln7fab-gnugrep-3.11/bin:/nix/store/rx2wig5yhpbwhnqxdy4z7qivj9ln7fab-gnugrep-3.11/sbin:/nix/store/l974pi8a5yqjrjlzmg6apk0jwjv81yqw-findutils-4.9.0/bin:/nix/store/l974pi8a5yqjrjlzmg6apk0jwjv81yqw-findutils-4.9.0/sbin:/nix/store/gwsk1v8pkyd8ds1gpjhv6wl95rcxfpwd-getent-glibc-2.38-27/bin:/nix/store/gwsk1v8pkyd8ds1gpjhv6wl95rcxfpwd-getent-glibc-2.38-27/sbin:/nix/store/cx01qk0qyylvkgisbwc7d3pk8sliccgh-glibc-2.38-27-bin/bin:/nix/store/cx01qk0qyylvkgisbwc7d3pk8sliccgh-glibc-2.38-27-bin/sbin:/nix/store/9gp61969lhj6flfyrbhfxmf4mgnxlbcf-shadow-4.14.1/bin:/nix/store/9gp61969lhj6flfyrbhfxmf4mgnxlbcf-shadow-4.14.1/sbin:/nix/store/5xjkyf24mb3pk3xkglxzqyww601d1lgk-net-tools-2.10/bin:/nix/store/5xjkyf24mb3pk3xkglxzqyww601d1lgk-net-tools-2.10/sbin:/nix/store/wijccjzl2g8knym08ixzbhqp06p8d2ck-util-linux-2.39.2-bin/bin:/nix/store/wijccjzl2g8knym08ixzbhqp06p8d2ck-util-linux-2.39.2-bin/sbin
+ _status=0
+ trap '_status=1 _localstatus=$?' ERR
+ _localstatus=0
+ XDG_CONFIG_HOME=/home/foo-dogsquared/.config
+ '[' -d /var/guix/profiles/per-user/foo-dogsquared/current-guix ']'
+ ln -sf /var/guix/profiles/per-user/foo-dogsquared/current-guix /home/foo-dogsquared/.config/guix/current
ln: failed to create symbolic link '/home/foo-dogsquared/.config/guix/current/current-guix': Read-only file system
++ _status=1
++ _localstatus=1
```
## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/272893
base-commit: 6a6d3373898c5fbd3ab8626e965f8b80cc932bb4
