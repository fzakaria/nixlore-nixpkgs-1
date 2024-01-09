From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] compressFirmwareXz: never compress lib/firmware/edid
Date: Tue, 09 Jan 2024 13:19:17 +0000
Message-ID: <279828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279828
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this allows us not to pass `compressFirmware = false;` inside EDID derivations as this mechanic very tricky to discover.

related to #279789

## Description of changes

Always skips `edid` directory when doing compression, leaving it intact.

## Things done

I have tested it end-to-end through https://github.com/nazarewk-iac/nix-configs/commit/b9d935fca851e63a719e9bf6242c91bb10e1fe7d by using `nixos-rebuild switch` and inspecting image with `lsinitrd`:
```shell
$ lsinitrd $(cat /boot/loader/entries/*.conf | grep initrd | tail -n 1 | sed 's#initrd /efi#/boot/EFI#g') | grep 'firmware'
drwxr-xr-x   0 root     root            0 Jan  1  1970 ./nix/store/1419nq86gk6fkicq1y847d0ivgikap74-linux-6.6.10-modules-shrunk/lib/firmware/
drwxr-xr-x   0 root     root            0 Jan  1  1970 ./nix/store/1419nq86gk6fkicq1y847d0ivgikap74-linux-6.6.10-modules-shrunk/lib/firmware/edid/
-r--r--r--   0 root     root          128 Jan  1  1970 ./nix/store/1419nq86gk6fkicq1y847d0ivgikap74-linux-6.6.10-modules-shrunk/lib/firmware/edid/PG278Q_120.bin
-r--r--r--   0 root     root          128 Jan  1  1970 ./nix/store/1419nq86gk6fkicq1y847d0ivgikap74-linux-6.6.10-modules-shrunk/lib/firmware/edid/PG278Q_60.bin
-r--r--r--   0 root     root          128 Jan  1  1970 ./nix/store/1419nq86gk6fkicq1y847d0ivgikap74-linux-6.6.10-modules-shrunk/lib/firmware/edid/U2711_60.bin
drwxr-xr-x   0 root     root            0 Jan  1  1970 ./nix/store/1419nq86gk6fkicq1y847d0ivgikap74-linux-6.6.10-modules-shrunk/lib/firmware/rtl_nic/
-r--r--r--   0 root     root          864 Jan  1  1970 ./nix/store/1419nq86gk6fkicq1y847d0ivgikap74-linux-6.6.10-modules-shrunk/lib/firmware/rtl_nic/rtl8105e-1.fw.xz
...
```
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
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/279828
base-commit: 25458834aaff8a1da5027fd7b9e808e5d059f973
