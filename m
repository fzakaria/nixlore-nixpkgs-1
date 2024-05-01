From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskellPackages.universe-some: remove broken flag
Date: Wed, 01 May 2024 22:01:54 +0000
Message-ID: <308378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308378
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

I'm not sure why the test suite fails - in my code I do callCabal2nix on current master, which at first glance is the same as the latest revision on hackage. Looking at the logs for both builds I see the same deps being used with 9.4.8 so no idea why this one is failing.
```
test/Test.hs:37:1: error: [GHC-39999]
    • Ambiguous type variable ‘m0’ arising from a use of ‘deriveUniverseSome’
      prevents the constraint ‘(DeriveUniverseSome
                                  (m0 Language.Haskell.TH.Lib.Internal.Decs))’ from being solved.
      Probable fix: use a type annotation to specify what ‘m0’ should be.
      Potentially matching instance:
        instance [safe] DeriveUniverseSome a => DeriveUniverseSome [a]
          -- Defined in ‘Data.Universe.Some.TH’
        ...plus one instance involving out-of-scope types
        (use -fprint-potential-instances to see them all)
    • In the expression:
        deriveUniverseSome
          [d| instance Universe b => UniverseSome (Tag2 b) |]
   |
37 | deriveUniverseSome [d| instance Universe b => UniverseSome (Tag2 b) |]
   | ^^^^^^^^^^^^^^^^^^

test/Test.hs:37:20: error: [GHC-39999]
    • Ambiguous type variable ‘m0’ arising from a quotation bracket
      prevents the constraint ‘(Language.Haskell.TH.Syntax.Quote
                                  m0)’ from being solved.
      Probable fix: use a type annotation to specify what ‘m0’ should be.
      Potentially matching instance:
        instance Language.Haskell.TH.Syntax.Quote IO
          -- Defined in ‘Language.Haskell.TH.Syntax’
        ...plus one instance involving out-of-scope types
        (use -fprint-potential-instances to see them all)
    • In the first argument of ‘deriveUniverseSome’, namely
        ‘[d| instance Universe b => UniverseSome (Tag2 b) |]’
      In the expression:
        deriveUniverseSome
          [d| instance Universe b => UniverseSome (Tag2 b) |]
   |
37 | deriveUniverseSome [d| instance Universe b => UniverseSome (Tag2 b) |]
```
## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [x] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/308378
base-commit: a48f3268c7b745ffe9a057b3c5e5a2b97ef68c7a
