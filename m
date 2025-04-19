From: "Maxwell-lt" <Maxwell-lt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python312Packages.woob
Date: Sat, 19 Apr 2025 05:57:35 +0000
Message-ID: <399969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399969
X-GitHub-Login: Maxwell-lt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

* Run `nix build github:nixos/nixpkgs#python312Packages.woob`.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/295231962

### Relevant log output

```console
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for woob-3.6-py3-none-any.whl
  - rich~=13.0 not satisfied by version 14.0.0
```

### Additional context

The cause of this build failure is that python312Packages.rich was updated from 13.9.4 to 14.0.0, which no longer satisfies woob's version constraint. This was performed in commit 6c22a1c2f187b1d6fdfcdb9104aa9b8a3c8e312b, and merged in PR #395156.

The primary impact of this issue is that KMyMoney no longer builds on the latest unstable, as it depends on woob.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.15, NixOS, 25.05 (Warbler), 25.05.20250325.698214a`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos"`
 - channels(maxwell): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/4m21g6b3bq78vn5skaxjmqwg7fnir87j-source`

### Notify maintainers

woob maintainer: @DamienCassou 
rich maintainer: @risicle 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/399969
