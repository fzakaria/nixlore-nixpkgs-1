From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zig: building static packages requires static compiler
Date: Sat, 07 Jun 2025 19:08:51 +0000
Message-ID: <414824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414824
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Trying to build a static Zig application will also pull in a static version of the Zig compiler which in turn pulls in a static version of LLVM.

### Steps to reproduce
```console
$ env NIX_PATH=nixpkgs=channel:nixpkgs-unstable nix-build -A pkgsStatic.ncdu '<nixpkgs>'
these 7 derivations will be built:
  /nix/store/3jhwr9pr8872nv1ih66a3nk8739bzh76-llvm-static-x86_64-unknown-linux-musl-19.1.7.drv
  /nix/store/6k0rq806j05s9vr75jalab3ar4yvci70-lld-static-x86_64-unknown-linux-musl-19.1.7.drv
  /nix/store/w9965a5y028chajdqrbki6zm30alc23j-clang-at-least-16-LLVMgold-path.patch.drv
  /nix/store/r4lh3rknsk4psyifyf1f5advc0ns5f34-clang-static-x86_64-unknown-linux-musl-19.1.7.drv
  /nix/store/7wz2iqwxb7pmzrns42r7zcqkk3bfh48l-zig-static-x86_64-unknown-linux-musl-0.14.1.drv
  /nix/store/c833b913cpvrziwdvpcs5fidz3v49xp0-zig-hook.drv
  /nix/store/2azla0xc9z1zfmld6wcc0kadcgjchf6v-ncdu-static-x86_64-unknown-linux-musl-2.8.2.drv
```
### Expected behaviour

No rebuild of the compiler. I don't think building static packages should require a static compiler.

### Screenshots

_No response_

### Relevant log output

_No response_

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.32, NixOS, 25.05 (Warbler), 25.05.20250605.4792576`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/0sg4h9ihh33mpg0lsc8idsir4zb9p2xj-source`

### Notify maintainers

@andrewrk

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
GitHub: https://github.com/NixOS/nixpkgs/issues/414824
