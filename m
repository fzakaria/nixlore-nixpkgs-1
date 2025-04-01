From: "alt-romes" <alt-romes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cc-wrapper: Warning when passing --target to clang
Date: Tue, 01 Apr 2025 14:22:04 +0000
Message-ID: <395191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395191
X-GitHub-Login: alt-romes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

Passing `--target=...` to `cc-wrapper` issues a warning that cannot be turned off and which ignores -Werror.
```
Warning: supplying the --target argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
```

What's concerning is that `--target` is often necessary in Clang invocations on macOS because target ambiguity can cause compilations issues (somehow related to Rosetta).

Why is cc-wrapper warning about --target when it is an important flag in clang invocations?

This came up in the Haskell GHC issue tracker (https://gitlab.haskell.org/ghc/ghc/-/issues/25907) but really we do not want to drop `--target` when the underlying compiler is clang.

### Steps to reproduce

```
cc --target=aarch64-darwin main.c
```
on any simple C program.

### Expected behaviour

No warning.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.3.0, macOS 15.3.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/crrwsv142k1vkwdba7q26y73760n4bll-source`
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
GitHub: https://github.com/NixOS/nixpkgs/issues/395191
