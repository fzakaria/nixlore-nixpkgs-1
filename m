From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cudaPackages.cuda_compat: automatically discover libnvrm* on jetsons
Date: Sun, 10 Dec 2023 17:28:12 +0000
Message-ID: <273389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273389
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

...in a very cursed way. PoC/not for merging. Related to https://github.com/NixOS/nixpkgs/pull/267247

This is arguably very much wrong but still up for a discussion.
CC @NixOS/cuda-maintainers @yannham @Kiskae

## Description of changes

The approach is to add `libnvrm*`' impure location to the compat libcuda's RUNPATH. However, that doesn't work out of the box, because `libnvrm*` have many dependencies, including libstdc++, and unless we preload them they're looked up in the fhs locations only to fail ([in a few more words](https://matrix.to/#/%23dev%3Anixos.org/%24f8tKj_FO2ygOhYnfR_cnRMed5F7dkwPEldUWXvTCRXE?via=someonex.net&via=matrix.org&via=snug.si&via=turbo.ooo))

Note that none of this is required with jetpack-nixos, because they control their `libnvrm*` and thus they can patchelf them

This seems to work sometimes:
```
$ uname -a
Linux ubuntu 5.10.104-tegra #1 SMP PREEMPT Sun Mar 19 07:55:28 PDT 2023 aarch64 aarch64 aarch64 GNU/Linux
$ nix registry pin nixpkgs github:NixOS/nixpkgs/66bd9f07d7fec5327721a3d8a315ef21ca7536a7
$ nix build -f "<nixpkgs>" --arg config '{ allowUnfree = true; cudaSupport = true; cudaCapabilities = [ "7.2" ]; cudaEnableForwardCompat = false; }' cudaPackages.cuda_compat -o cuda_compat
$ LD_LIBRARY_PATH=$PWD/cuda_compat/compat nix run -f "<nixpkgs>" --arg config '{ allowUnfree = true; cudaSupport = true; cudaCapabilities = [ "7.2" ]; cudaEnableForwardCompat = true; }' cudaPackages.saxpy
...
Runtime version: 11080
Driver version: 11080
...
$ LD_LIBRARY_PATH=$PWD/cuda_compat/compat nix-shell --arg config '{ allowUnfree = true; cudaSupport = true; cudaCapabilities = [ "7.2" ]; cudaEnableForwardCompat = true; }' -p '(python3.withPackages (ps: with ps; [ torch ]))' --run python
...
copying path '/nix/store/vywlw4kkrk52njgrd689wnw6fzwcvaws-python3.11-torch-2.1.1' from 'https://cuda-maintainers.cachix.org'...
copying path '/nix/store/3xk5x49b4ydl6k5xy9c6k4hdkg0q8h6w-python3.11-triton-2.0.0' from 'https://cuda-maintainers.cachix.org'...
...
building '/nix/store/sf7jxbqb4jss01s9g0hgzzfppkz8fq90-python3-3.11.6-env.drv'...
created 541 symlinks in user environment
Python 3.11.6 (main, Oct  2 2023, 13:45:54) [GCC 12.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import torch
>>> torch.cuda.is_available()
True
>>> torch.version.cuda
'11.8'
$ nix shell nixpkgs#glibc.bin --command ldd ./cuda_compat/compat/libcuda.so
        linux-vdso.so.1 (0x0000ffff9b198000)
        libstdc++.so => /nix/store/vs8vyaymrvskn5qvbr9vsdx8267n5gjq-gcc-12.3.0-lib/lib/libstdc++.so (0x0000ffff993c0000)
        libnvrm_host1x.so => /usr/lib/aarch64-linux-gnu/tegra/libnvrm_host1x.so (0x0000ffff99390000)
        libnvrm_chip.so => /usr/lib/aarch64-linux-gnu/tegra/libnvrm_chip.so (0x0000ffff99370000)
        libnvsocsys.so => /usr/lib/aarch64-linux-gnu/tegra/libnvsocsys.so (0x0000ffff99350000)
        libnvsciipc.so => /usr/lib/aarch64-linux-gnu/tegra/libnvsciipc.so (0x0000ffff99320000)
        libnvos.so => /usr/lib/aarch64-linux-gnu/tegra/libnvos.so (0x0000ffff992f0000)
        libnvrm_sync.so => /usr/lib/aarch64-linux-gnu/tegra/libnvrm_sync.so (0x0000ffff992d0000)
        libc.so.6 => /nix/store/cv8mfy5wdfwfw4iwhdlkl4ddy8apl667-glibc-2.38-27/lib/libc.so.6 (0x0000ffff99120000)
        libnvrm_gpu.so => /usr/lib/aarch64-linux-gnu/tegra/libnvrm_gpu.so (0x0000ffff990b0000)
        libnvrm_mem.so => /usr/lib/aarch64-linux-gnu/tegra/libnvrm_mem.so (0x0000ffff99090000)
        libm.so.6 => /nix/store/cv8mfy5wdfwfw4iwhdlkl4ddy8apl667-glibc-2.38-27/lib/libm.so.6 (0x0000ffff98fe0000)
        libdl.so.2 => /nix/store/cv8mfy5wdfwfw4iwhdlkl4ddy8apl667-glibc-2.38-27/lib/libdl.so.2 (0x0000ffff98fb0000)
        librt.so.1 => /nix/store/cv8mfy5wdfwfw4iwhdlkl4ddy8apl667-glibc-2.38-27/lib/librt.so.1 (0x0000ffff98f80000)
        libpthread.so.0 => /nix/store/cv8mfy5wdfwfw4iwhdlkl4ddy8apl667-glibc-2.38-27/lib/libpthread.so.0 (0x0000ffff98f50000)
        libgcc_s.so.1 => /nix/store/vs8vyaymrvskn5qvbr9vsdx8267n5gjq-gcc-12.3.0-lib/lib/libgcc_s.so.1 (0x0000ffff98f10000)
        /nix/store/cv8mfy5wdfwfw4iwhdlkl4ddy8apl667-glibc-2.38-27/lib/ld-linux-aarch64.so.1 (0x0000ffff9b15b000)
```
## Things done

- Built on platform(s)
  - [ ] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/273389
base-commit: 63dd8e1d2e81aaecb7de9b70ca143a607b19a3b9
