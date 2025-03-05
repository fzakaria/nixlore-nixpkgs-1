From: "NomAnor" <NomAnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python311Packages.boost: Boost is build without numpy support
Date: Wed, 05 Mar 2025 13:53:14 +0000
Message-ID: <387299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387299
X-GitHub-Login: NomAnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

The python boost package is build without numpy support.

Looking at the instantiation
https://github.com/NixOS/nixpkgs/blob/6af28b834daca767a7ef99f8a7defa957d0ade6f/pkgs/top-level/python-packages.nix#L1802-L1807
it seems the intention is to build it with numpy support.

https://github.com/NixOS/nixpkgs/commit/772eef91686974b7710081a9a77e5c0e287c25e8 changed how the `enablePython` attribute behaves. It now needs `enableNumpy` as well.

### Steps to reproduce

```
nix build nixpkgs#python311packages.boost
ls result/lib
```

### Expected behaviour

The python boost packages should have numpy support

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.72-1-lts, Arch Linux, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.26.2`
 - nixpkgs: `/nix/store/6vks86iq3mzm0s5va04psvnc7c64lvjz-nixpkgs-23.05/nixpkgs`

### Notify maintainers

@jonringer 
@hjones2199  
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
GitHub: https://github.com/NixOS/nixpkgs/issues/387299
