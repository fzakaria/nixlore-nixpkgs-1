From: "xzfc" <xzfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Add Intel VTune
Date: Sat, 27 Apr 2024 03:47:53 +0000
Message-ID: <307132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307132
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

[website]: https://www.intel.com/content/www/us/en/developer/tools/oneapi/vtune-profiler.html
[wiki]: https://en.wikipedia.org/wiki/VTune

This PR brings Intel VTune Profiler v2025.0.1 ([website], [wiki]), a proprietary performance analysis tool for x86-based machines.
This PR consists of the following additions:

### 1. Application Package
1. Name: `vtune-oneapi-vtune`.
2. Ernomous installed size of 1.6 GiB.
3. Provides a desktop entry for `vtune-gui`, a CLI utility `vtune`, and a lot more.
4. Uses the same package name as the official deb/rpm packages made by Intel.
5. Most of the files are installed to `$out/opt/intel/oneapi/vtune`, following the same structure as the official packages.
6. The `opt/…/bin64` directory contains a lot of garbage, so I've added only the bare minimum to `$out/bin`.

### 2. Sampling Drivers Package
1.  Name: `linuxPackages.vtune-sepdk`.
2.  Kernel drivers to enable hardware event-based sampling for VTune Profiler. ([website](https://www.intel.com/content/www/us/en/docs/vtune-profiler/user-guide/2024-1/sep-driver.html))
3.  It's possible to use these drivers without installing the application package, e.g., if [running VTune Profiler in a Docker container](https://www.intel.com/content/www/us/en/docs/vtune-profiler/user-guide/2023-0/run-from-container.html).
4.  The package provides `*.ko` files as well as `insmod-*` and `rmmod-*` scripts (upstream) to load/unload the modules.
5.  In order to use these modules, a user should be in the `vtune` group.
6.  These modules are optional, and basic profiling could be performed by configuring `/proc/sys/kernel` parameters instead.
7.  Caveat: loading the modules directly using `modprobe` could lead to kernel panics, so using the provided scripts is recommended.
8.  Caveat: these scripts might want to create `vtune` group if it doesn't exist. The NixOS module handles this.

9.  The source of these modules is available from either:
    - The same installer package as the application, i.e., a 547.8MiB archive.
    - An 612KiB `*.tar.gz` file [at the Intel website](https://www.intel.com/content/www/us/en/developer/articles/code-sample/vtune-profiler-sampling-driver-downloads.html). It's a bit outdated and belongs to VTune v2023.1.

    I've used the former to keep versions of both packages in sync.
    We might add the later if there's a demand for it.

10. Modules self-report their licenses as "Dual BSD/GPL" (run `modinfo sep5 pax socperf3`), but:
    - The source package is a part of large proprietary archive. (see above)
    - A few header files contain an unclear license notice. Might be an oversight.

    So, I've marked the package as `unfree bsd3 gpl2Only`.

### 3. NixOS module
1.  Option name: `programs.vtune`.
2.  Enable it to install both the application and the kernel module, or just one of them.
3.  It provides a systemd service to load/unload the modules, similar to the official packages.
4.  Allocates a new group id `vtune` in `nixos/modules/misc/ids.nix`.

### 4. Dependencies
1.  `safeclib` v3.3.0. Some `*.so` in the application package is linked to this particular version of `safeclib`.
2.  Some `*.so` dependencies for the vendored python are missing.
    I'm not sure if they are worth adding as I haven't stumbled upon any issues yet.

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
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [x] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/307132
base-commit: c5442f8503a5dd5c8d1614fc45b6772a30ef05be
