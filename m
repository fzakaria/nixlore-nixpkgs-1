From: "fazo96" <fazo96@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] comfyui: init
Date: Sat, 18 Nov 2023 22:01:15 +0000
Message-ID: <268378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268378
X-GitHub-Login: fazo96
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This adds [ComfyUI](https://github.com/comfyanonymous/ComfyUI), an advanced [Stable Diffusion](https://en.wikipedia.org/wiki/Stable_Diffusion) web based UI. Fixes #227006

~~I plan to also add a service to be able to configure this properly.~~ This PR includes a service for running the web app plus a system to manage "custom nodes" which are ComfyUI plugins, and packages one that I use.

ComfyUI does not do versions, so ~~I am using the commit hash as version~~ I am setting the version as recommended by @rnhmjoj.

## Things done

~~Due to having to build `torch`, the build takes very long. I plan to let this build tomorrow while I am not using the computer then fix any issues with the derivation after that.~~

I changed base so I could leverage the package cache and got it to build and run. I also tested the service.

Some [very recently merged developments](https://github.com/NixOS/nixpkgs/pull/267334) allow this to automatically run with CUDA or with ROCm support depending on the `nixpkgs` configuration, however I am trying to detect that so I can automatically run this with `--cpu` in case both are off, otherwise it crashes on startup.

On `aarch64-darwin` ComfyUI can leverage Apple's build of `torch` to use the hardware acceleration (similar to CUDA and rocM) but I am not sure if torch is packaged properly for this on darwin.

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
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/268378
base-commit: 490e56703fe3225772ea112e6ba9404ed4f7ece2
