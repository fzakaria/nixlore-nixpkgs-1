From: "tarunbod" <tarunbod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rocmPackages: add gfx1200 and gfx1201 to gpuTargets
Date: Fri, 06 Jun 2025 23:27:20 +0000
Message-ID: <414610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414610
X-GitHub-Login: tarunbod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add support for the Radeon RX 9070 and 9070 XT GPUs to the rocmPackages packages.

I have been using the following overlay with no issues for a few weeks now as my system flake configuration, meaning rocm 6.3.3 does support gfx1201 (it was also added in the [build scripts for rocm 6.3.3](https://github.com/ROCm/ROCm/pull/4162/files#diff-bb9131461b56379a142cae8958dc5cea8245394518316bc09561c79ee7265fbdR9), but not documented):
```nix
unstable = import nixpkgs-unstable {
  inherit system;
  overlays = [
    (final: prev: {
      rocmPackages = prev.rocmPackages // rec {
        clr = (prev.rocmPackages.clr.override {
          localGpuTargets = [ "gfx1201" ];
        }).overrideAttrs (oldAttrs: {
          passthru = oldAttrs.passthru // {
            gpuTargets = oldAttrs.passthru.gpuTargets ++ [ "gfx1201" ];
          };
        });

        rocminfo = (prev.rocmPackages.rocminfo.override {
          clr = clr;
        });

        rocblas = (prev.rocmPackages.rocblas.override {
          clr = clr;
        });

        rocsparse = (prev.rocmPackages.rocsparse.override {
          clr = clr;
        });

        rocsolver = (prev.rocmPackages.rocsolver.override {
          clr = clr;
        });

        hipblas = (prev.rocmPackages.hipblas.override {
          clr = clr;
        });

        hipblaslt = (prev.rocmPackages.hipblaslt.override {
          clr = clr;
        });
      };
    })
  ];

  config.allowUnfree = true;
};
```
I figured I would make the changes in nixpkgs as well.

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
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [Nixpkgs 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/doc/manual/release-notes/rl-2505.section.md) Nixpkgs Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
- [NixOS 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) NixOS Release notes)
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/414610
base-commit: c4599bbc37c8f558e093a0da8ab08fcce67054f6
