From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Add Module System error contexts for `imports` and module argument infinite recursions
Date: Sat, 04 Jan 2025 20:42:52 +0000
Message-ID: <370967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370967
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies for the combined PR. They intersect at `checkConfigNotError`. Can split if desired nonetheless.

This adds two new error contexts, and a little addition to the test runner.

# Loading imports of module
```
       … while loading imports of module `/home/user/nixpkgs/lib/tests/modules/import-configuration.nix`
```
- only for the latest ok-ish module, not the whole chain
- see commit message

# Infinite recursion through module argument
```
       … while calling 'config''
         at /home/user/h/nixpkgs/lib/modules.nix:509:9:
          508|       config' =
          509|         name:
             |         ^
          510|           builtins.addErrorContext

       … *risky* while evaluating the module fixpoint, `config`

       Note that the module structure and `imports` fundamentally can not depend on the module fixpoint!
       An argument `someUnknownArg` was not provided externally through .specialArgs., so we try to load it from the module fixpoint...
       If the following message is "infinite recursion", this was the cause, and possible solutions include:
       - Perhaps someUnknownArg was misspelled.
       - Make sure that the module was loaded into the right context.
       - Provide the argument externally through `specialArgs`.
       - Structure the module such that the top level attribute set and special attributes like `config`, `imports` and `config._module.args` do not refer to `someUnknownArg`.
         (Except perhaps in a deeper structure, like a more deeply nested attribute, or a `mkIf` condition.)

       The above explanation is new. If it is inaccurate or out of place, please report a minimal example in a Nixpkgs issue and ping the Module System maintainers.


       error: infinite recursion encountered
```
for an example like
```nix
let
  b =
    { someUnknownArg, ... }: {
      imports = [ someUnknownArg ];
    };
in
{
  _file = "a";
  imports = [ b ];
}
```
This has to be the fanciest error message. I am pretty confident about this error message, but I don't have proof, hence the question to report back, which self-destructs in about a year.

Everyone with an up to date Nix will see these traces, even without `--show-trace`.

# Dump traces

`DUMP_TRACES=1` now lets us see all error traces in the test suite, including successful ones.

-----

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
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/370967
base-commit: 8d8cd44c0512a3817d35769caa7b3b904e3dd6a4
