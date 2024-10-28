From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] labwc: 0.8.0 -> 0.8.1
Date: Mon, 28 Oct 2024 22:40:03 +0000
Message-ID: <351990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351990
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


needs `libsfdo` so added commit [libsfdo: init at 0.1.3](https://github.com/NixOS/nixpkgs/pull/351990/commits/a4da81bfacf61703a178c37d70a4dbabf81db3d5) of closed #351987
https://github.com/labwc/labwc/blob/master/NEWS.md#081

- [x] versionCheckHook works
- [x] `ldd` shows `libsfdo` gets linked:
> ldd /nix/store/kk2lcg93g4m6s0snyhyksvb7q14g59lr-labwc-0.8.1/bin/labwc |grep sfdo
	libsfdo-basedir.so.0 => /nix/store/w7pp98frg8762cjfw4idkfflcrnsrd41-libsfdo-0.1.3/lib/libsfdo-basedir.so.0 (0x00007f1ea1f76000)
	libsfdo-desktop.so.0 => /nix/store/w7pp98frg8762cjfw4idkfflcrnsrd41-libsfdo-0.1.3/lib/libsfdo-desktop.so.0 (0x00007f1ea1f6b000)
	libsfdo-icon.so.0 => /nix/store/w7pp98frg8762cjfw4idkfflcrnsrd41-libsfdo-0.1.3/lib/libsfdo-icon.so.0 (0x00007f1ea1f60000)
	libsfdo-desktop-file.so.0 => /nix/store/w7pp98frg8762cjfw4idkfflcrnsrd41-libsfdo-0.1.3/lib/libsfdo-desktop-file.so.0 (0x00007f1ea0cdb000)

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
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/351990
base-commit: 75e28c029ef2605f9841e0baa335d70065fe7ae2
