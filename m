From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] corretto{11,17,19}: init at 11.0.20.9.1/17.0.8.8.1/19.0.2.7.1
Date: Fri, 27 Oct 2023 08:39:13 +0000
Message-ID: <263736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263736
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This PR adds several versions of [Amazon Corretto](https://aws.amazon.com/corretto/). Corretto is basically OpenJDK with patches provided by Amazon. The Corretto derivations (in this PR) are based on the OpenJDK derivations (`overrideAttr`). I believe this is justified as a rebuild from scratch (`stdenv.mkDerivation`) would have to include all nixpkgs-specific fixes for OpenJDK, too.

There has been a [previous attempt](https://github.com/NixOS/nixpkgs/pull/55156) to include Corretto which was declined. I assume because it was stale? This PR would close https://github.com/NixOS/nixpkgs/issues/244456. Furthermore, this issue https://github.com/NixOS/nixpkgs/issues/114795 raises some concerns:
* I think the trademark is not a problem. The derivations make it clear, that this is *not* OpenJDK.
* Also, here, the distribution is built from source. No binary is patched. I therefore assume the running-modified-binaries argument is invalid.
* My personal use case for using Corretto is because my employer happens to use it. Our build environment even [enforces](https://docs.gradle.org/current/userguide/toolchains.html#sec:vendors) the vendor. I currently use OpenJDK on my NixOs machine and can't run an unmodified version of the build pipeline.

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
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md); although I have some open questions:
  - See PR comments for details.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/263736
base-commit: 7af2e245a661940fd61b8031439f0a0ad8939d17
