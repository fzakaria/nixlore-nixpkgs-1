From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] callFunction: init
Date: Thu, 14 Dec 2023 08:36:07 +0000
Message-ID: <274179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274179
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

There's a lot of use cases within nixpkgs where we use `callPackage` when we don't really want to add a `.override` or `.overrideDerivation` method (because mkOverride is universally called) to the resulting attr set. Some examples:
- Package sets
- non-derivation AttrSets in general

However, `callPackage` is commonly used because it's so darn convenient. This just allows for an alternative.
```
[00:34:21] jon@jon-desktop /home/jon/projects/nixpkgs (callfunction)
$ nix-instantiate --eval -E 'with import ./. {}; callFunction ({ python3 }: "python3 path: ${python3}") { }'
"python3 path: /nix/store/5k91mg4qjylxbfvrv748smfh51ppjq0g-python3-3.11.6"
[00:34:36] jon@jon-desktop /home/jon/projects/nixpkgs (callfunction)
$ nix-instantiate --eval -E 'with import ./. {}; callFunction ({ python3 }: "python3 path: ${python3}") { python3 = python39; }'
"python3 path: /nix/store/s8f7vcj0wc94vf12k6smlb7igbq9xmvl-python3-3.9.18"

$ nix-instantiate --eval -E 'with import ./. {}; callFunction ({ python3 }: "python3 path: ${python3}") { python310 = python39; }'
error:
       … from call site

         at «string»:1:21:

            1| with import ./. {}; callFunction ({ python3 }: "python3 path: ${python3}") { python310 = python39; }
             |                     ^

       … while calling 'callFunctionWith'

         at /home/jon/projects/nixpkgs/lib/customisation.nix:184:36:

          183|   */
          184|   callFunctionWith = autoArgs: fn: args:
             |                                    ^
          185|     let

       error: function 'anonymous lambda' called with unexpected argument 'python310'

       at «string»:1:35:

            1| with import ./. {}; callFunction ({ python3 }: "python3 path: ${python3}") { python310 = python39; }
             |                                   ^
       Did you mean python3?
```
When working on #272830, I noticed that if I called `protobufVersion` with `callPackage`, that the packages in the package set inherited `override` from the package set scope... which was awkward. So I used `import + inherit`, but a `callFunction` call would have been nicer.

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
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/274179
base-commit: d6afa889a37a21df93ab4d3e9f9e1c21bd3fc1e2
