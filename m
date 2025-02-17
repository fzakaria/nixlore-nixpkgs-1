From: "s-and-witch" <s-and-witch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgsStatic.haskell.compiler.*: unable to install any compiler that is newer than ghc948
Date: Mon, 17 Feb 2025 03:50:35 +0000
Message-ID: <382735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382735
X-GitHub-Login: s-and-witch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

There is an open source project, where I have to support static builds via nix. This project mainly uses ghc 9.6, but I have to support ghc 9.4 builds because this is the only version with working static ghc compiler. I'm aware of #275304, however we don't use template-haskell (or at least I don't know that for sure) and I wanted to try it out.

The problem is that it is not even possible to try other versions of ghc, because they all break due to a failing assertion:
```
$ nix shell n\#pkgsStatic.haskell.compiler.ghc96
...
       error: assertion failed
       at /nix/store/2iiakfq898bpp3w9zi8ag1al8l6mw82h-source/pkgs/development/compilers/ghc/common-hadrian.nix:264:1:
          263| # It is currently impossible to cross-compile GHC with Hadrian.
          264| assert stdenv.buildPlatform == stdenv.hostPlatform;
             | ^
          265|
```
### Steps to reproduce

Try to evaluate any package from `pkgsStatic.haskell.compiler` that is newer that GHC 9.4.8

### Expected behaviour

Working compiler, or a build error, or something else

### Screenshots

_No response_

### Relevant log output
```console
error:
       … while evaluating the attribute 'ghc966'
         at /nix/store/2iiakfq898bpp3w9zi8ag1al8l6mw82h-source/pkgs/top-level/haskell-packages.nix:297:7:
          296|       };
          297|       ghc966 = callPackage ../development/compilers/ghc/9.6.6.nix {
             |       ^
          298|         bootPkgs =

       … while calling a functor (an attribute set with a '__functor' attribute)
         at /nix/store/2iiakfq898bpp3w9zi8ag1al8l6mw82h-source/lib/customisation.nix:306:7:
          305|     if missingArgs == { } then
          306|       makeOverridable f allArgs
             |       ^
          307|     # This needs to be an abort so it can't be caught with `builtins.tryEval`,

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: assertion failed
       at /nix/store/2iiakfq898bpp3w9zi8ag1al8l6mw82h-source/pkgs/development/compilers/ghc/common-hadrian.nix:264:1:
          263| # It is currently impossible to cross-compile GHC with Hadrian.
          264| assert stdenv.buildPlatform == stdenv.hostPlatform;
             | ^
          265|
```
### Additional context

_No response_

### System metadata

I think that this section is not relevant, but here it is:

Command output
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.12, NixOS, 25.05 (Warbler), 25.05.20250207.d98abf5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.0-dev-pre20250207-00a1afe
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/rabbit/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/rabbit/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/rabbit/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/rabbit/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/r4mpr318cc9x7a2q9y54r5vdbnzivjzh-lix-2.93.0-dev-pre20250207-00a1afe/share`
 - nixpkgs: `/nix/store/2iiakfq898bpp3w9zi8ag1al8l6mw82h-source`
```
### Notify maintainers

@sternenseemann @maralorn @nh2

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/382735
