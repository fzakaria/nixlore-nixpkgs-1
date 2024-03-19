From: "stuebinm" <stuebinm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] treewide: add meta.mainProgram to (almost) all packages with a single binary
Date: Tue, 19 Mar 2024 02:22:58 +0000
Message-ID: <297084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297084
X-GitHub-Login: stuebinm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Set `meta.mainProgram` automatically for "trivial" cases of packages which produce only one binary (as determined by the nixpkgs-unstable channel's `program.sqlite` database).

## Motivation:

https://github.com/NixOS/nixpkgs/pull/246386 has deprecated the assumption that a package's main program (if not set explicitly otherwise) has the same name as the package itself. Thus using `lib.getExe` on a vast number of existing packages has become essentially unsupported.

Unfortunately, it seems infeasable to set `mainProgram` for all existing packages manually. A rough estimate of the problem's scale was given in  https://github.com/NixOS/nixpkgs/issues/219567#issuecomment-1459241963, which estimates last year that there were around ~5500 packages affected.

I've previously opened individual PRs adding `mainProgram` to single packages when I came across one where it was missing, but honestly I don't look forward to dealing with this until ~2030 at least (rate estimated by running the above-linked script again now), so I thought it was worth looking at another approach.

## Implementation

Builing on @emilylange's script (linked above), it's pretty easy to get a list of candidate packages which produce exactly one binary (which must hence be that package's `mainProgram`), but which do not actually set this in their `meta` block. I consider these "trivial" cases to be fixed. Currently (before this PR), there are 6921 of these.

Using `meta.position`, it is further (mostly) easy to get each candidate's definition site (exception: things produced e.g. via the builders in `build-support/trivial-builders`, where `meta.position` points to the builder's definition instead).

Candidates can then have a `meta.mainProgram` entry added to their source automatically, for which I [wrote a little rust tool to edit package definitions](https://stuebinm.eu/git/nixq/tree/src/main.rs?id=48534f8c321cb33190a3cc80a9c364ffbf68c878) (loosely based on [nix-doc-munge](https://github.com/pennae/nix-doc-munge) which was written for the doc migration from AsciiDoc).

### Consideration & special cases:

The automatic rewriting does two things:
-   if the package definition already has a `meta` block, it will add a  `mainProgram = ...` in the next line after the `description` entry
-   if it does not yet have a meta block, it will add a    `meta.mainProgram = ..` attribute to the end of the attribute set
-   however, some language-specific build systems (notably haskell) do     not have a separate `meta` block and instead keep `description`,    `mainProgram`, etc., as direct attributes of the package    description. I have found no better way to reliably identify these    than to see if the derivation has a top-level `description` (or    similar) attribute; in this case, no `meta` block will be created.

### Results

Of 5457 files defining the candidate packages, 5373 were edited; in 84 cases my script did nothing:
 - most of these are files that occur more than once in `meta.position` of different    packages, which I simply chose to ignore
 - in 20 cases it found no suitable place for the `meta` attribute
 - in 15 cases it found an existing `meta` attrset but failed to edit it (these
   lack `description` attributes, and it only knows how to insert something after that)

Re-searching for candidates with the changes applied reduced their number to 381. Still not nothing, but a lot more manageable.

### Unexpected results

I thought this would be a no-op as far as packages are concerned, but turns out it is not:

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built:

- python311Packages.waitress-django
- python311Packages.waitress-django.dist
- python312Packages.waitress-django
- python312Packages.waitress-django.dist

This is a single package which has `src = ./.` set, so since its own package definition is part of the source, it does get changed.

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
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/297084
base-commit: bf8c4dafb6bb8e164f5136b4698f53971dc1235b
