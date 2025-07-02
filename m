From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchCargoVendor: git workspace member with source outside of it vendors incorrectly
Date: Wed, 02 Jul 2025 01:16:24 +0000
Message-ID: <421657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421657
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

The bug was encountered with a crate called `avian2d`. When fetched through `crates.io`, it works fine (since it's preprocessed) with both plain cargo and while building through nix. But if you try to fetch it through a git dependency, the wrong directory gets vendored and the source that needs compiling isn't included. This is due to the strange directory structure of `avian`:

```
.
├── Cargo.toml          # workspace manifest
├── crates
│   ├── avian2d         # this directory gets vendored verbatim, notice how it doesn't contain any source
│   │   ├── benches
│   │   ├── Cargo.toml  # workspace member, lib.path = "../../src/lib.rs"
│   │   └── examples
│   ├── avian3d
│   │   ├── assets
│   │   ├── benches
│   │   ├── Cargo.toml  # workspace member, lib.path = "../../src/lib.rs"
│   │   └── examples
└── src                 # actual source for both avian2d and avian3d
```



### Steps to reproduce

MVRE: https://github.com/dtomvan/rust_workspace_inheritance_test/

```sh
git clone https://github.com/dtomvan/rust_workspace_inheritance_test/
pushd rust_workspace_inheritance_test
cargo build # passes
nix build # fails
git switch with-crates-io
cargo build # passes
nix build # passes
```



### Expected behaviour

Each build command should pass

### Screenshots

_No response_

### Relevant log output

```console
Compiling avian2d v0.2.0 (https://github.com/Jondolf/avian.git?tag=v0.2.0#5b809012)
error: couldn't read `/build/cargo-vendor-dir/avian2d-0.2.0/../../src/lib.rs`: No such file or directory (os error 2)

error: could not compile `avian2d` (lib) due to 1 previous error
```

### Additional context

As discovered in: https://github.com/NixOS/nixpkgs/issues/406228#issuecomment-3016320407

A long rambling by me about why this might be happening: https://github.com/NixOS/nixpkgs/issues/406228#issuecomment-3016726595 .

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.3, NixOS, 25.11 (Xantusia), 25.11.20250628.30e2e28`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/prgpgaygyyqvcjryhmsgvvhsxc3dh5d5-source`


### Notify maintainers

@NixOS/rust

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
GitHub: https://github.com/NixOS/nixpkgs/issues/421657
