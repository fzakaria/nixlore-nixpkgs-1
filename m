From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `ldc` and all other Dlang programs: SIGSEGV on macOS 15.4 (fixed upstream; released as beta, but see notes)
Date: Sun, 13 Apr 2025 20:39:43 +0000
Message-ID: <398443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398443
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

Any programs written in D (including `ldc` itself) immediately get a segmentation fault in `pthread_getspecific` when run on macOS Sequoia 15.4.

### Steps to reproduce

With flakes:
```console
$ nix run nixpkgs\#ldc -- --help
zsh: segmentation fault  nix run nixpkgs\#ldc -- --help
```

With channels:
```console
$ nix-shell -p ldc --run 'ldc2 --help'
/private/tmp/nix-shell-70672-0/rc: line 3: 70681 Segmentation fault: 11  ldc2 --help
```

I have also tried running `literate` and `dstep`, with the same result.

### Expected behaviour

Dlang programs should execute successfully, like on previous macOS versions.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

This is an upstream issue in `druntime`, reported as dlang/dmd#21126 and ldc-developers/ldc#4899. It was caused by an undocumented change in how `dyld` handles thread-local variables on macOS 15.4. Upstream has merged the fix in dlang/dmd#21176 and ldc-developers/ldc#4877, neither of which have made it into releases yet from what I can tell.

Adding https://github.com/ldc-developers/ldc/commit/60079c3b596053b1a70f9f2e0cf38a287089df56 as a patch to `ldc` results in a compiler that still won't run on 15.4 (because it was built by a bootstrap compiler that is still affected) but produces executables that _will_ run on 15.4. [Downgrading the bootstrap `ldc` to 1.28.1](https://github.com/Rhys-T/nur-packages/commit/7135e59529b17098248672a0e8fb2491967a8968) as suggested in https://github.com/dlang/dmd/issues/21126#issuecomment-2775948553 etc. seems to get `ldc` itself running on 15.4 as well.

This issue apparently happens with `dmd` as well (since it uses the same `druntime`), but I can't test it here because it's marked as broken on `x86_64-darwin`. Probably affects `aarch64-darwin`, though.

### System metadata

 - system: `"x86_64-darwin"`
     - haven't tested it on `aarch64-darwin`, but the upstream issue was reported as happening there too
 - host os: `Darwin 24.4.0, macOS 10.16`
     - actual macOS version: 15.4
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.13`
 - channels(root): `"nixpkgs-24.11-darwin"`
     - also happens on `nixpkgs-unstable`, and with flakes
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

### Are you using nix-darwin?

No, I am not using nix-darwin.

### Notify maintainers

`ldc` and `dmd`: @lionello @jtbx 
`dmd` only: @dukc

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/398443
