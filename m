From: "LordMZTE" <LordMZTE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rust-analyzer: does not find symbols from rust stdlib
Date: Sat, 01 Mar 2025 17:33:44 +0000
Message-ID: <386155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386155
X-GitHub-Login: LordMZTE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

`rust-analyzer` will not discover symbols from the rust standard library. Other functionality works. The following is logged repeatedly for various file from the standard library:
```
ERROR flycheck 0: File with cargo diagnostic not found in VFS: file not found: /build/rustc-1.84.1-src/library/core/src/option.rs
```
### Steps to reproduce

1. Set up neovim with rust-analyzer, for example using nvim-lspconfig with default settings.
2. Open any rust project.
3. Attempt to view documentation of any type from the standard library.
4. Review the LSP log output by issuing `:LspLog`

### Expected behaviour

The language server can successfully show documentation for stdlib types, go to their definition and so on.v

### Screenshots

_No response_

### Relevant log output
```console
<...>
"2025-03-01T18:23:04.467550941+01:00 ERROR flycheck 0: File with cargo diagnostic not found in VS: file not found: /build/rustc-1.84.1-src/library/alloc/src/boxed.rs
"2025-03-01T18:23:04.474155046+01:00 ERROR flycheck 0: File with cargo diagnostic not found in VS: file not found: /build/rustc-1.84.1-src/library/alloc/src/boxed.rs
"2025-03-01T18:23:04.475886418+01:00 ERROR flycheck 0: File with cargo diagnostic not found in VS: file not found: /build/rustc-1.84.1-src/library/core/src/option.rs
"2025-03-01T18:23:04.477784002+01:00 ERROR flycheck 0: File with cargo diagnostic not found in VS: file not found: /build/rustc-1.84.1-src/library/core/src/option.rs
"2025-03-01T18:23:04.560772313+01:00 ERROR flycheck 0: File with cargo diagnostic not found in VS: file not found: /build/rustc-1.84.1-src/library/alloc/src/boxed.rs
"2025-03-01T18:23:04.563406632+01:00 ERROR flycheck 0: File with cargo diagnostic not found in VS: file not found: /build/rustc-1.84.1-src/library/alloc/src/boxed.rs
"2025-03-01T18:23:04.565010534+01:00 ERROR flycheck 0: File with cargo diagnostic not found in VS: file not found: /build/rustc-1.84.1-src/library/core/src/option.rs
"2025-03-01T18:23:04.566516754+01:00 ERROR flycheck 0: File with cargo diagnostic not found in VS: file not found: /build/rustc-1.84.1-src/library/core/src/option.rs
"2025-03-01T18:24:06.472447014+01:00 ERROR flycheck 0: File with cargo diagnostic not found in VS: file not found: /build/rustc-1.84.1-src/library/alloc/src/boxed.rs
"2025-03-01T18:24:06.475577356+01:00 ERROR flycheck 0: File with cargo diagnostic not found in VS: file not found: /build/rustc-1.84.1-src/library/alloc/src/boxed.rs
<...>
```
### Additional context

This comment in the package source seems to refer to this issue: https://github.com/NixOS/nixpkgs/blob/6313551cd05425cd5b3e63fe47dbc324eabb15e4/pkgs/by-name/ru/rust-analyzer-unwrapped/package.nix#L70

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.17, NixOS, 25.05 (Warbler), 25.05.20250228.624ad16`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.25.5`
 - nixpkgs: `/nix/store/53pmzsk7v8ynw0hw1g9zn4z3l813sjyn-source`

### Notify maintainers

@oxalica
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
GitHub: https://github.com/NixOS/nixpkgs/issues/386155
