From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/32] python3Packages: unbreak packages that no longer seem to be broken (mostly on Darwin)
Date: Thu, 06 Jun 2024 20:57:25 +0000
Message-ID: <317828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317828
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

I ran the following very hacky command to generate a list of all `python311Packages` that were marked as `broken`, but where the build process on `aarch64-darwin` "succeeds" (in that it exits with status 0):
```fish
nix eval --json -f . python3Packages --apply \
  'builtins.mapAttrs (name: value: if (builtins.tryEval value).success && value != null then value.meta.broken or null else null)' | \
    jq -r 'to_entries | map(select(.value == true) | .key) | .[]' | \
    sed -E 's/(.*)/python311Packages.\1/' | \
    env NIXPKGS_ALLOW_BROKEN=1 NIXPKGS_ALLOW_UNFREE=1 parallel -j8 \
      'nix build -f . {} 2>/dev/null && echo "{}" || true'
```
For each of those I then inspected the package definition, and if there wasn't any obvious reason why they were marked as `broken` (aside from having simply failed to build in the past on the relevant platform), I unmarked them as `broken`, and built them on `aarch64-{darwin,linux}` and `x86_64-darwin` while scanning the build log. If the packages built without issue, and nothing caught my eye in the build log, I commit the changes.

Here's the list of packages I left marked as `broken` (mostly due to there being some sort of clear evidence they might have runtime issues, etc.) even though their builds did succeed:
```
dataset
django-q
imagecodecs-lite
prometrix
sqlalchemy-migrate
stytra
sunpy
telethon-session-sqlalchemy
```
I opted to create a commit for each package, but would be happy to bundle all the changes into one commit if that would be preferable.

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/317828
base-commit: 28874370ae4496495dbfad3c7aa45bdd5503579e
