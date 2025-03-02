From: "peat-psuwit" <peat-psuwit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] linux-rpi & raspberrypifw: stable_20241008 -> stable_20250127, raspberrypiWirelessFirmware: unstable-2024-02-26 -> unstable-2024-12-23
Date: Sun, 02 Mar 2025 19:29:06 +0000
Message-ID: <386454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386454
X-GitHub-Login: peat-psuwit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- linux-rpi contains change between upstream 6.6.51 and 6.6.74 + RPi-specific changes. [This compare] might paint some picture on what additional commits are made on top of 6.6.74, but I'm not sure if I specify the compare arguments correctly.
- [raspberrypifw changes] contain 1 actual firmware upgrade and 2 kernel binary upgrades.
- Change of raspberrypiWirelessFirmware comes from firmware-nonfree. [Changes] include new Wi-Fi firmware for WPA3 offload and new symlinks for CM5 and Raspberry  Pi 500.

[This compare]: https://github.com/raspberrypi/linux/compare/4407146cf3fcfe8883f6123b89f861a11cc4e4df...stable_20250127
[raspberrypifw changes]: https://github.com/raspberrypi/firmware/compare/1.20241008...1.20250127
[Changes]: https://github.com/RPi-Distro/firmware-nonfree/compare/223ccf3a3ddb11b3ea829749fbbba4d65b380897...a6ed59a078d52ad72f0f2b99e68f324e7411afa1

## Things done

- Built on platform(s)
  - [ ] x86_64-linux (N/A)
  - [x] aarch64-linux (For linux_rpi4)
  - [ ] x86_64-darwin (N/A)
  - [ ] aarch64-darwin (N/A)
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/386454
base-commit: 7d9aad8339e93ac70af2aae1dfceadd9e951d3c4
