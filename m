From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python311Packages.cvxopt: use LP64 blas on darwin; fix build
Date: Sun, 26 Nov 2023 00:22:38 +0000
Message-ID: <270016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270016
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

darwin builds were using the ILP64 openblas library which causes the build to segufault in the unittests, which might be why the unit tests were disabled on darwin.

ILP64 is [unsupported](https://github.com/cvxopt/cvxopt/issues/169#issuecomment-647091432) so it was a bug for darwin to use it in the first place.

this change aligns darwin to the linux build to use LP64 blas / lapack libraries. this also aligns with the assert at the top of the file which asserts blas and lapack are LP64. [nixpkgs blas & lapack point to openblasCompat which is the openblas LP64](https://nixos.org/manual/nixpkgs/unstable/index.html#sec-overlays-alternatives-blas-lapack), the opeblas package is ILP64. numpy and most (all) other math python packages require LP64.

the darwin unit test is enabled and now passes after this change as do the consumers of this package which were segfaulting in their unit tests.

Fixes: https://github.com/NixOS/nixpkgs/issues/271105
ZHF: #265948
https://hydra.nixos.org/build/241904734
note: the hydra failure is for python311Packages.cvxpy but that is just because it's unit tests run and were segfaulting in cvxopt

Result of `nixpkgs-review pr 270016` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  33 packages marked as broken and skipped:

- labplot
- python310Packages.pot
- python310Packages.pot.dist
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
- python311Packages.pot
- python311Packages.pot.dist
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

  28 packages built:

- python310Packages.cvxopt
- python310Packages.cvxopt.dist
- python310Packages.cvxpy
- python310Packages.cvxpy.dist
- python310Packages.osqp
- python310Packages.osqp.dist
- python310Packages.picos
- python310Packages.picos.dist
- python310Packages.qpsolvers
- python310Packages.qpsolvers.dist
- python310Packages.qutip
- python310Packages.qutip.dist
- python310Packages.scikit-survival
- python310Packages.scikit-survival.dist
- python311Packages.cvxopt
- python311Packages.cvxopt.dist
- python311Packages.cvxpy
- python311Packages.cvxpy.dist
- python311Packages.osqp
- python311Packages.osqp.dist
- python311Packages.picos
- python311Packages.picos.dist
- python311Packages.qpsolvers
- python311Packages.qpsolvers.dist
- python311Packages.qutip
- python311Packages.qutip.dist
- python311Packages.scikit-survival
- python311Packages.scikit-survival.dist

<hr>

Result of `nixpkgs-review pr 270016` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

  48 packages built:

- cantor (libsForQt5.cantor ,plasma5Packages.cantor)
- labplot
- python310Packages.bambi
- python310Packages.bambi.dist
- python310Packages.blackjax
- python310Packages.blackjax.dist
- python310Packages.cvxopt
- python310Packages.cvxopt.dist
- python310Packages.cvxpy
- python310Packages.cvxpy.dist
- python310Packages.jaxopt
- python310Packages.jaxopt.dist
- python310Packages.osqp
- python310Packages.osqp.dist
- python310Packages.picos
- python310Packages.picos.dist
- python310Packages.pot
- python310Packages.pot.dist
- python310Packages.qpsolvers
- python310Packages.qpsolvers.dist
- python310Packages.qutip
- python310Packages.qutip.dist
- python310Packages.scikit-survival
- python310Packages.scikit-survival.dist
- python311Packages.bambi
- python311Packages.bambi.dist
- python311Packages.blackjax
- python311Packages.blackjax.dist
- python311Packages.cvxopt
- python311Packages.cvxopt.dist
- python311Packages.cvxpy
- python311Packages.cvxpy.dist
- python311Packages.jaxopt
- python311Packages.jaxopt.dist
- python311Packages.osqp
- python311Packages.osqp.dist
- python311Packages.picos
- python311Packages.picos.dist
- python311Packages.pot
- python311Packages.pot.dist
- python311Packages.qpsolvers
- python311Packages.qpsolvers.dist
- python311Packages.qutip
- python311Packages.qutip.dist
- python311Packages.scikit-survival
- python311Packages.scikit-survival.dist
- sage
- sageWithDoc

## Description of changes

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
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

### Priorities

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/270016
base-commit: 94bd988819788873c4cb9c0d4850cba1eeac75d0
