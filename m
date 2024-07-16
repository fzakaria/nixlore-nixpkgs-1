From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] dotnet: use unpacked packages in store
Date: Tue, 16 Jul 2024 13:19:28 +0000
Message-ID: <327651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327651
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This is still a bit of a WIP, although it does pass nixpkgs-review on linux and darwin, and fetch-deps works on everything in nixpkgs.  I mostly just want to do some more cleanup passes and pull out some incidental changes into separate commits.

The idea here is that we keep packages in `$out/share/nuget/packages/[name]/[version]`, unpacked, in a structure that's compatible with what you'd have in `~/.nuget/packages`.  Then in a hook, we point `$NUGET_FALLBACK_PACKAGES` at all the dependencies.  We also create a source, which contains 'stub' `.nupkg` files, containing only the `.nuspec`, and add it to the root `nuget.config`.

There are still some rough edges.  For example, `dotnet tool restore` doesn't really play nice with `$NUGET_PACKAGES`, and we still need to treat the package directory as a 'source' for projects that don't have locked dependencies.  In order to deal with this, we pass `installable = true` to `mkNugetDeps`, which tells it to create full `.nupkg` files instead of stubs.

Other highlights:

- we patch (e.g. interpreter, rpaths, shebangs) all packages in nix-store, rather than after restore
- fetch-deps is now more closely based on the package derivation
- we strip existing nuget.config files (except in fetch-deps), and create a new one in the build root
- output packages are always unpacked (even if a .nupkg also exists), which stops runtime dependencies from being obfuscated
- `projectReferences` is now obsolete, and packages can be used from any build input

FYI @NixOS/dotnet @Smaug123 (aside: would you like to be added to the dotnet team?)

Questions:

- should we leave `.nupkg` generation for (dependent) build time, and keep them out of the store altogether?

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [x] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/327651
base-commit: bd230b5c3f38a7ce0825dfd941284289115b3edb
