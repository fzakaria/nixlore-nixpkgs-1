From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pynac: remove
Date: Tue, 18 Mar 2025 14:30:04 +0000
Message-ID: <390974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390974
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

The package is broken (see below) and has been archived in 2021: https://github.com/pynac/pynac.
```
inifcns_orthopoly.cpp: In function 'GiNaC::ex GiNaC::chebyt_eval(const ex&, const ex&)':
inifcns_orthopoly.cpp:59:9: error: 'fmpz_poly_init' was not declared in this scope; did you mean 'fmpq_poly_init'?
   59 |         fmpz_poly_init(p);
      |         ^~~~~~~~~~~~~~
      |         fmpq_poly_init
inifcns_orthopoly.cpp:60:9: error: 'fmpz_poly_chebyshev_t' was not declared in this scope
   60 |         fmpz_poly_chebyshev_t(p, static_cast<ulong>(numn.to_long()));
      |         ^~~~~~~~~~~~~~~~~~~~~
inifcns_orthopoly.cpp:61:19: error: 'fmpz_poly_length' was not declared in this scope; did you mean 'fmpq_poly_length'?
   61 |         int len = fmpz_poly_length(p);
      |                   ^~~~~~~~~~~~~~~~
      |                   fmpq_poly_length
inifcns_orthopoly.cpp:66:17: error: 'fmpz_poly_get_coeff_mpz' was not declared in this scope; did you mean 'fmpq_poly_get_coeff_fmpz'?
   66 |                 fmpz_poly_get_coeff_mpz(bigint, p, i);
      |                 ^~~~~~~~~~~~~~~~~~~~~~~
      |                 fmpq_poly_get_coeff_fmpz
inifcns_orthopoly.cpp:72:9: error: 'fmpz_poly_clear' was not declared in this scope; did you mean 'fmpq_poly_clear'?
   72 |         fmpz_poly_clear(p);
      |         ^~~~~~~~~~~~~~~
      |         fmpq_poly_clear
inifcns_orthopoly.cpp: In function 'GiNaC::ex GiNaC::chebyu_eval(const ex&, const ex&)':
inifcns_orthopoly.cpp:118:9: error: 'fmpz_poly_init' was not declared in this scope; did you mean 'fmpq_poly_init'?
  118 |         fmpz_poly_init(p);
      |         ^~~~~~~~~~~~~~
      |         fmpq_poly_init
inifcns_orthopoly.cpp:119:9: error: 'fmpz_poly_chebyshev_u' was not declared in this scope
  119 |         fmpz_poly_chebyshev_u(p, static_cast<ulong>(numn.to_long()));
      |         ^~~~~~~~~~~~~~~~~~~~~
inifcns_orthopoly.cpp:120:19: error: 'fmpz_poly_length' was not declared in this scope; did you mean 'fmpq_poly_length'?
  120 |         int len = fmpz_poly_length(p);
      |                   ^~~~~~~~~~~~~~~~
      |                   fmpq_poly_length
inifcns_orthopoly.cpp:125:17: error: 'fmpz_poly_get_coeff_mpz' was not declared in this scope; did you mean 'fmpq_poly_get_coeff_fmpz'?
  125 |                 fmpz_poly_get_coeff_mpz(bigint, p, i);
      |                 ^~~~~~~~~~~~~~~~~~~~~~~
      |                 fmpq_poly_get_coeff_fmpz
inifcns_orthopoly.cpp:131:9: error: 'fmpz_poly_clear' was not declared in this scope; did you mean 'fmpq_poly_clear'?
  131 |         fmpz_poly_clear(p);
      |         ^~~~~~~~~~~~~~~
      |         fmpq_poly_clear
At global scope:
cc1plus: note: unrecognized command-line option '-Wno-parentheses-equality' may have been intended to silence earlier diagnostics
make[2]: *** [Makefile:808: libpynac_la-inifcns_orthopoly.lo] Error 1
make[2]: Leaving directory '/build/source/ginac'
make[1]: *** [Makefile:496: all-recursive] Error 1
make[1]: Leaving directory '/build/source'
make: *** [Makefile:403: all] Error 2
```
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
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/390974
base-commit: f3565357d48e8755f0c0dc14b77b1f9d65eaa115
