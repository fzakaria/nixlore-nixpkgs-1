From: "dinvlad" <dinvlad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kata-runtime: 3.7.0 -> 3.16.0
Date: Mon, 05 May 2025 20:30:21 +0000
Message-ID: <404480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404480
X-GitHub-Login: dinvlad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an upgrade of `kata-runtime` package from `3.7.0` to `3.16.0`, along with associated QEMU VM image whose kernel is now `6.12.22` (from `6.1.62`). I could not see any breaking changes, according to the major version and the releases page: https://github.com/kata-containers/kata-containers/releases

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
  - [ ] [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - [ ] and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - [ ] or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - [ ] made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
  - [x] there are no package tests in the original package, but I tested that both `nix-build -A kata-runtime` and `nix-build -A kata-runtime.kata-images` complete successfully
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
  ```
   /nix/store/7s9q69sn8d95xg9rzdnh2h5hnck60q4z-kata-runtime-3.16.0/bin/kata-runtime --version
   kata-runtime  : 3.16.0
      commit   : <<unknown>>
      OCI specs: 1.1.0+dev
   
   /nix/store/7s9q69sn8d95xg9rzdnh2h5hnck60q4z-kata-runtime-3.16.0/bin/kata-monitor --version
   kata-monitor
    Version:       0.3.0
    Go version:    go1.24.2
    Git commit:
    OS/Arch:       linux/amd64
    
    /nix/store/7s9q69sn8d95xg9rzdnh2h5hnck60q4z-kata-runtime-3.16.0/bin/containerd-shim-kata-v2 --version
    Kata Containers containerd shim (Golang): id: "io.containerd.kata.v2", version: 3.16.0, commit:
    
    docker run --rm --runtime io.containerd.kata.v2 alpine uname -r
    6.12.22
   ```
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/404480
base-commit: 10af3103c5d299dd79f5a8d4cb233a4efa01dc60
