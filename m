From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] {nix,lix}: add withNixDebug overrideable
Date: Fri, 02 Aug 2024 15:00:33 +0000
Message-ID: <331794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331794
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Motivation for change

The Nixpkgs stdenv documents an environment variable called [`NIX_DEBUG`](https://nixos.org/manual/nixpkgs/unstable/#var-stdenv-NIX_DEBUG) but provides no mechanism to set it. After a thorough search through Nix and Nixpkgs history, it must be set _inside Nix_ when the derivation build environment is concocted.

What's the value of this environment variable? It allows the nixpkgs stdenv to produce more verbose logging output, allowing curious users such as myself deeper insight into how the stdenv works and what the impact of my changes might be.

Why does Nix itself have to be recompiled? Any other solution changes the input hash of the derivation, and changing the stdenv's hash means recompiling a _lot_.

The upstream Nix and Lix projects provide no such functionality to edit the environment variables while building. Nor really should they. This is a fast path to unsoundness in the general case. (We'll leave FODs and impureEnvVars alone.)

### What would better look like?

Both projects support *structured output logging* (through the `@nix { "action": "msg", "level": "[0-7]", "msg": "some message" }` special messages output to the file descriptor that `$NIX_LOG_FD` points to.

I haven't deeply explored how these log messages show up in the `nix-build`, `nix build`, and family of Nix tools, nor how they get persisted to disk or propagated over the network for remote builders.

My intuition, and those of everyone I've spoken to on Matrix about this, is that better looks like using this structured logging functionality to _always_ output diagnostic logging from the nixpkgs stdenv, then using the log level filtering behavior to control how and where it's displayed.

## Description of changes

This is a complete hack: a set of patches to each Nix and Lix that allows a variant version that sets the `NIX_DEBUG` environment value to the user's choice.

I (@philiptaron) do not honestly believe this PR will or even ought to be merged. It exists in part to have something that people can search for if they also wonder how the heck to set `NIX_DEBUG` to get this diagnostic logging.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/331794
base-commit: 9295d8ef80cc9ee7f7bdfba801d63238e245a073
