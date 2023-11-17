From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] python311Packages.scs: fix build; 3.2.3 -> 3.2.4
Date: Fri, 17 Nov 2023 21:13:33 +0000
Message-ID: <268178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268178
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

numpy change 1.25.1 -> 1.26.1  237a5900169af2ce9b56ac1e2e77575fcaf9310c  moved away from distutils and the scs build was unable to locate the blas and lapack libs and failed.

this change fixes the build by adding env vars so the build can locate the blas lapack libs for linux and the Accelerate lib for darwin. scs is then updated to 3.2.4. incorporates upstream PR https://github.com/bodono/scs-python/pull/78 to use pkg-config and add myself as maintainer so i can remove the patches on the next version update.

Note that the linear algebra library for darwin is Accelerate as that is prioritized over blas / lapack by the build.

https://hydra.nixos.org/build/241138404
ZHF: #265948

bambi failures due to numpy < 1.26 constraints in pytensor

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  28 packages marked as broken and skipped:

- python310Packages.qiskit
- python310Packages.qiskit-aer
- python310Packages.qiskit-aer.dist
- python310Packages.qiskit-finance
- python310Packages.qiskit-finance.dist
- python310Packages.qiskit-ibmq-provider
- python310Packages.qiskit-ibmq-provider.dist
- python310Packages.qiskit-ignis
- python310Packages.qiskit-ignis.dist
- python310Packages.qiskit-nature
- python310Packages.qiskit-nature.dist
- python310Packages.qiskit-optimization
- python310Packages.qiskit-optimization.dist
- python310Packages.qiskit.dist
- python311Packages.qiskit
- python311Packages.qiskit-aer
- python311Packages.qiskit-aer.dist
- python311Packages.qiskit-finance
- python311Packages.qiskit-finance.dist
- python311Packages.qiskit-ibmq-provider
- python311Packages.qiskit-ibmq-provider.dist
- python311Packages.qiskit-ignis
- python311Packages.qiskit-ignis.dist
- python311Packages.qiskit-nature
- python311Packages.qiskit-nature.dist
- python311Packages.qiskit-optimization
- python311Packages.qiskit-optimization.dist
- python311Packages.qiskit.dist

  4 packages failed to build:

- python310Packages.bambi
- python310Packages.bambi.dist
- python311Packages.bambi
- python311Packages.bambi.dist

  24 packages built:

- python310Packages.blackjax
- python310Packages.blackjax.dist
- python310Packages.cvxpy
- python310Packages.cvxpy.dist
- python310Packages.jaxopt
- python310Packages.jaxopt.dist
- python310Packages.qpsolvers
- python310Packages.qpsolvers.dist
- python310Packages.qutip
- python310Packages.qutip.dist
- python310Packages.scs
- python310Packages.scs.dist
- python311Packages.blackjax
- python311Packages.blackjax.dist
- python311Packages.cvxpy
- python311Packages.cvxpy.dist
- python311Packages.jaxopt
- python311Packages.jaxopt.dist
- python311Packages.qpsolvers
- python311Packages.qpsolvers.dist
- python311Packages.qutip
- python311Packages.qutip.dist
- python311Packages.scs
- python311Packages.scs.dist

## Description of changes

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
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/268178
base-commit: 6dfcd5ea1a354edb5329d6fc1dbd6a482db3cd14
