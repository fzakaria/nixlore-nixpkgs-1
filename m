From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] elixir: make 1.15 default and pin existing pkgs to 1.14
Date: Sun, 29 Oct 2023 21:12:12 +0000
Message-ID: <264236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264236
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Set `elixir_1_15` as the default version of Elixir.  Also pin existing packages to use `elixir_1_14`.  They can update to later Elixir versions at their leisure.

Practically, pinning the Elixir version for a package requires overriding the `elixir` and `beamPackages.elixir` versions.  Some packages didn't actually use `elixir`, but I overrode it anyway because it would be very easy to add it as a dep and forget to override it.  For some of the services, I also had to `passthru` the Elixir package.

## Changes

### Updated to `elixir_1_15`

- `pkgs.elixir`
- `pkgs.formats.elixirConf`
- `livebook` (was already on 1_15 and overriding `beamPackages` doesn't seem to change anything, but it was being used so I overrode it just in case)

### Unchanged (was already pinned to elixir_1_14)

- RabbitMQ

### Pinned to `elixir_1_14`

All of these were pinned to `elixir_1_14`, so this PR shouldn't change anything for them.  They all build fine on 1.14.  Out of curiousity, I also checked whether they build on 1.15.

#### Does *NOT* build on 1.15
- Pleroma (tests fail with a TLS error on master: `SSLError(SSLCertVerificationError(1, "[SSL: CERTIFICATE_VERIFY_FAILED] certificate verify failed: Hostname mismatch, certificate is not valid for 'pleroma.nixos.test'`)
- Mobilizon (tests fail with a database migration error on master: `ERROR 42501 (insufficient_privilege) permission denied for schema public`)
- Plausible (no tests)

#### Builds with 1.15 (unknown if it fails at runtime)
- Akkoma (tests pass on 1_14)
- sonic-pi (no tests)
- mix2nix (no tests)

## Things done

- Built on platform(s)
  - [X] x86_64-linux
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
- [X] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/264236
base-commit: a905c3a544a422b92db99758489e20d84ed755cb
