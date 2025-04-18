From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wine: wineWowPackages.stable consistently crashes on startup with Unhandled page fault
Date: Fri, 18 Apr 2025 11:26:34 +0000
Message-ID: <399714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399714
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

wine immediately crashes on startup with something like

`wine: Unhandled page fault on write access to 0000000140020AD8 at address 00006FFFFFF55318 (thread 002c), starting debugger...`

I first encountered this "in the wild" on my system with the Windows packages I actually use, also checked with a basic portable install of Notepad++, and finally also tried the NixOS test below.

### Steps to reproduce

`nix-build -A nixosTests.wine.wineWowPackages-base` on nixpkgs `3e5bb71d1ab409b4110a66b8aa340d664892579a` (and current master).

### Expected behaviour

wine doesn't crash

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I've been trying to bisect, but it's been slow going:

```
git bisect start
# status: waiting for both good and bad commits
# good: [cb1ad127c67d3e899026a6a971edb2ffbe16f4e3] libblake3: 1.7.0 -> 1.8.0 (#394833)
git bisect good cb1ad127c67d3e899026a6a971edb2ffbe16f4e3
# status: waiting for bad commit, 1 good commit known
# bad: [3e5bb71d1ab409b4110a66b8aa340d664892579a] calibre: 8.1.1 -> 8.2.1 (#397870)
git bisect bad 3e5bb71d1ab409b4110a66b8aa340d664892579a
# good: [ef23de156a071690481f75743aa32b8c582708e4] thunderbird-esr: 128.8.1esr -> 128.9.1esr (#396884)
git bisect good ef23de156a071690481f75743aa32b8c582708e4
# bad: [106212a4f5071a53600d1e8dd54d542f868d6009] Merge master into staging-next
git bisect bad 106212a4f5071a53600d1e8dd54d542f868d6009
# bad: [81517b2c52348a6c512b3217d96b9f3bb28f13da] python313Packages.fonttools: 4.55.3 -> 4.56.0
git bisect bad 81517b2c52348a6c512b3217d96b9f3bb28f13da
# good: [a9cf0041df5291fd369d3f82868605ac74a9b304] doc/packages/python-tree-sitter: add documentation
git bisect good a9cf0041df5291fd369d3f82868605ac74a9b304
# bad: [7a4ebefa7bf0d2fb772b6dd5a9b7113fb3d75b81] python3Packages.bindep: 2.12.0 -> 2.13.0
git bisect bad 7a4ebefa7bf0d2fb772b6dd5a9b7113fb3d75b81
```

Looking at the remaining commits I suspect it's the gcc compiler update `gcc14: 14-20241116 -> 14.2.1.20250322`.

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.2, NixOS, 25.05 (Warbler), 25.05.20250415.3e5bb71`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.1`
 - channels(frijters): `""`
 - channels(root): `""`
 - nixpkgs: `/nix/store/sb4mvbx998aynz67519014gr2i84zc42-source`
```

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/399714
