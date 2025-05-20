From: "Jaculabilis" <Jaculabilis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pagefind: --version reports v0.0.0
Date: Tue, 20 May 2025 20:43:16 +0000
Message-ID: <409187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409187
X-GitHub-Login: Jaculabilis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

The version number appears to be lost during the build process. The `pagefind` binary provided by nixpkgs reports a zero version, which is incorrect.

### Steps to reproduce

```
$ nix run github:nixos/nixpkgs#pagefind -- --version
pagefind 0.0.0
$ nix eval github:nixos/nixpkgs#pagefind.version
"1.3.0"

```

### Expected behaviour

The correct version number should be printed.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

The version appears to be read from `CARGO_PKG_VERSION` [here](https://github.com/CloudCannon/pagefind/blob/main/pagefind/src/options.rs#L307), so I thought it might be an easy fix, but my attempt to test that via override did not succeed:

```
nix-repl> :bl pagefind.overrideAttrs (prev: final: { CARGO_PKG_VERSION = "1.2.0";}) 

This derivation produced the following outputs:
  ./repl-result-out -> /nix/store/apgm499fhbdjarxyffjv06j424cprgvm-pagefind-1.2.0
[1]+  Stopped                 nix repl nixpkgs
$ /nix/store/apgm499fhbdjarxyffjv06j424cprgvm-pagefind-1.2.0/bin/pagefind --version
pagefind 0.0.0
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.87, NixOS, 24.11 (Vicuna), 24.11.20250430.3e362ce`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - nixpkgs: `/nix/store/zvcm4381s5n5ln759jvfbzqypk7wq0k2-source`


### Notify maintainers

@pbsds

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
GitHub: https://github.com/NixOS/nixpkgs/issues/409187
