From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/16] [Backport release-24.05] chromium: fetch src, {ungoogled-,}chromium,chromedriver: 130.0.6723.116 -> 131.0.6778.85, chromedriver: build from source
Date: Thu, 21 Nov 2024 15:25:06 +0000
Message-ID: <357925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357925
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Partial backports of a few PRs that are needed for #357371 and #357691:

- #318857
	- a269b980e929a1b39fa2f26428cb78a3dc78090d
	- a71762621bb17c2c19a31fa50926c78007907d76
	- 9a95b60a38ee6eaae603cc3e8aaf15ec469084ea
- #324894
	- 372fac0e5630120997c28283129c57ff9ff9379f
	- 4919b62fde5fbeb9a5bc518d0edb813616f5b12e
- #329204
	- dc969616d4bec9af888548330cacd29b6c68404e
- #332752
	- d3a139bf97854d493821f5390dd8da6c034cac2b
- #357371
	- ebb40bd5c29f08765e6ed94d00a889e09a9e30de
	- 8dd2f1add978a4747a5962f2874b8ad20f86b01c
	- 875ae81fe547a7296f8386f977852d04186e975d
	- 54d69a3c7942dac4a7b41725b9f71b1ab143dc9c
	- eaa1bb9980eb6444076fce1470c568001c3b4f1f
- #357691
	- 68d51619a279eea68df7a656a7276877412e6347
	- bd84f1c657c79169651f84f06d6aa4204c6ca59c

We need the new fetch from source to get chromium M131, chromedriver and chromium major version must stay in sync.
Chromium releases roughly once a week, so if we don't do it this way, chromedriver will be rendered incompatible, or we have to flag everything as insecure or the next few weeks until 24.05 is EOL will be a pain to backport. 

This shouldn't cause any breakage.

nixpkgs-review will be posted below as usual.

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
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/357925
base-commit: 8ee6495436ee25263354070f926e0974333ce794
