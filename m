From: "usertam" <usertam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] libfaketime: 0.9.11 (linux), 0.9.10 (darwin) -> 0.9.12
Date: Sat, 07 Jun 2025 15:56:19 +0000
Message-ID: <414782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414782
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made several changes over at libfaketime upstream to fix darwin issues in the current `v0.9.11` release. All changes are now merged and released as `v0.9.12`. This is to avoid the awkward situation of the latest release entirely broken on darwin.

Now libfaketime should work with both regular `arm64` binaries and system `arm64e` binaries on darwin (need to disable SIP and enable the ABI first, see [README.OSX](https://github.com/wolfcw/libfaketime/blob/3ccdd344aadf1e317156fa5fb7c881f2c4404778/README.OSX#L170)):
```sh
$ /usr/bin/file $(which /bin/date)
/bin/date: Mach-O universal binary with 2 architectures: [x86_64:Mach-O 64-bit executable x86_64] [arm64e:Mach-O 64-bit executable arm64e]
/bin/date (for architecture x86_64):	Mach-O 64-bit executable x86_64
/bin/date (for architecture arm64e):	Mach-O 64-bit executable arm64e
$ /usr/bin/file $(which date)
/nix/store/d72z8b7fvvcin2p84x7h5s0abkggplzc-coreutils-9.7/bin/date: Mach-O 64-bit executable arm64

$ nix build github:usertam/nixpkgs/patch/libfaketime#libfaketime --print-out-paths
/nix/store/nbr0fmgqi95v7lqmpbg5lid2gmkhwpq8-libfaketime-0.9.12
$ FAKETIME="2020-12-24 20:30:00" DYLD_INSERT_LIBRARIES=result/lib/faketime/libfaketime.1.dylib /bin/date
Thu 24 Dec 2020 20:30:00 HKT
$ FAKETIME="2020-12-24 20:30:00" DYLD_INSERT_LIBRARIES=result/lib/faketime/libfaketime.1.dylib date
Thu Dec 24 20:30:00 HKT 2020
```
No intentional changes on linux.
```sh
$ FAKETIME="2020-12-24 20:30:00" LD_PRELOAD=result/lib/libfaketime.so.1 date
Thu Dec 24 08:30:00 PM HKT 2020
```
## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [x] `sandbox = true`
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [Nixpkgs 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/doc/manual/release-notes/rl-2505.section.md) Nixpkgs Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
- [NixOS 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) NixOS Release notes)
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/414782
base-commit: 19597b9c3866f34fab0a96536d8dd76d8c8538d8
