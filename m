From: "25pwn" <25pwn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mlir: missing `libMLIR.so`
Date: Thu, 13 Mar 2025 04:18:55 +0000
Message-ID: <389430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389430
X-GitHub-Login: 25pwn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Fedora's [`mlir`](https://packages.fedoraproject.org/pkgs/llvm/mlir/fedora-rawhide.html) and Ubuntu's [`libmlir`](https://packages.ubuntu.com/plucky/amd64/libmlir-20/filelist) include `libMLIR.so`, but no nixpkgs packages do:

```sh
$ nix run github:nix-community/nix-index-database -- libMLIR.so
$
```

I'd try to add it myself but I'm not familiar enough with nix to do it. 


### Steps to reproduce

run `nix shell nixpkgs#llvmPackages_latest.mlir -c find /nix/store -iname libMLIR.so`

### Expected behaviour

there should be a `libMLIR.so`, but it does not exist

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```sh
$ nix shell nixpkgs#nix-info -c nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.0-0.rc4.36.fc43.x86_64, Fedora Linux, 43 (KDE Plasma Prerelease), nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.25.3`
 - nixpkgs: `not found`
```

### Notify maintainers

@dtzWill @Ericson2314 @alyssais @RossComputerGuy @rrbutani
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
GitHub: https://github.com/NixOS/nixpkgs/issues/389430
