From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] treewide: add missing installPhase hooks
Date: Fri, 09 Aug 2024 20:16:18 +0000
Message-ID: <333527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333527
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This was done throw the following command:
```bash
grep -rP "installPhase ="
    | cut -d ':' -f 1 \
    | xargs -i sh -c "grep -P 'runHook\s+preInstall' {} >/dev/null ||
echo '{}'" | python add_missing_hooks.py
```
with the following script:
https://gist.github.com/Sigmanificient/c68e03d1ad750a83233c6ab05761cbf2

`2432` hits, `68` miss are to be dealt with manually

Applying the following:
```diff
  installPhase = ''
+  runHook preInstall
+
  ...
+
+  runHook postInstall
'';
```
for matching:
```regex
(?P<decl>installPhase\s+=\s+(?:let(?:(?!\s+in\s+)(?:.|\n))+\s+in\s+)?)
'{2,3}\n?(?P<ident>\s+)?(?P<block>(?:(?!'{2,3};)(?:\n|.)?)+)(?P<quotes>'{2,3});
```
and (@emilazy suggestion):
```diff
- installPhase = "...";
+ installPhase = "runHook preInstall; ...; runHook postInstall";
```
matching:
```regex
(?P<ident>[ ]+)?(?P<decl>installPhase\s+=\s+)"(?P<block>.*)";
```
## Extra edits

Some minor adjustment were done to pass green on the CI:

- replaced tabs to spaces in `pkgs/build-support/dotnet/dotnetenv/build-solution.nix`
- removed `stdenv/linux`, `glibc` to avoid rebuilding `stdenv`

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
GitHub: https://github.com/NixOS/nixpkgs/pull/333527
base-commit: c0988ed5349fa0abc615e8e3cde9660d64396cef
