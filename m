From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] WIP: python3Packages.pytestCheckXfailHook: init
Date: Sun, 29 Oct 2023 14:21:52 +0000
Message-ID: <264175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264175
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This PR adds ~~`pytestCheckNetworkXfailHook`~~ `pytestCheckXfailHook`, a `pytestCheckHook` extension which by default stubs various network functions and make them instead raise `pytest.xfail(f"{endpoint=} is expected to fail in the nixpkgs sandbox")`.
_("xfail" means "eXpected fail")._

The PR currently inits the hook, followed by a showcase a few refactors it enables. The prime motivation for this hook, is that not having to selectively disable tests due to networking errors on every version bump will enable r-ryantm to do its job more often.

# TODOs and questions:

**don't merge before these are resolved**

* [ ] write docs for `pytestCheckXfailHook`
* [ ] bikeshed `Xfail` vs `XFail`
* [ ] bikeshed the name `pytestExtraXfailEndpoints` and `pytestExtraXfailExceptions`
* [ ] add more defaults to `pytestXfailEndpoints`
* [x] determine whether we want xfail endpoints at all
* [ ] determine whether we want xfail exceptions at all
* [ ] determine whether this is a sanctioned approach, or a last resort
    * An argument against is that this may xfail tests that don't need it.
    * The default xfailed endpoints will also xfail tests that only access `localhost`
* [ ] can and should `pytestCheckXfailHook` add `pytest-nixpkgs-xfail-hook` to `disallowedReferences`?
* [x] make it work with `pytest-xdist`
    * tests break when applied to `pynetdicom` along with `pytest-xdist`
    * is a mocking approach better?
* [ ] should packages be able to propagate additional defaults to `pytestExtraXfailEndpoints` and `pytestExtraXfailExceptions`?
* [ ] squash, and drop the showcase refactors. They may be better left to separate PRs
* [ ] backport to release-23.11 if it did not make it in time for the branch of
    * otherwise we'll get backport issues for packages that refactor to `pytestCheckNetworkXfailHook`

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
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/264175
base-commit: 647a6f42eef18d2e8367f1870dfa718640b8a63a
