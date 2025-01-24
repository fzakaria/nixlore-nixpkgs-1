From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mathematica: `webdoc = false` is broken?
Date: Fri, 24 Jan 2025 16:08:33 +0000
Message-ID: <376429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376429
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

The closure sizes of `mathematica.override { webdoc = true; }` and `mathematica.override { webdoc = false; }` are the same, even though they clearly use different installers, one of which is several GiBs larger and bundles all the documentation offline.

I guess one of the following is true:
1. `webdoc = false` does not actually bundle the documentation, it just uses the installer with bundled docs, but throws them away. In which case, I wish it was mentioned somewhere.
2. `webdoc = false` unintentionally loses the documentation during installation. This goes unnoticed, however, as you cannot even open the documentation in the first place (be it webdoc or bundled) due to #312742

### Steps to reproduce

Build `mathematica.override { webdoc = true; }` and `mathematica.override { webdoc = false; }`.
Compare the closure sizes.

### Expected behaviour

The sizes are different, as one of them bundles the documentation. Additionally, the expected by behavior is that opening documentation actually works, but that is not the case currently: #312742

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.10-arch1-1, Arch Linux, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/da70dd4rvxk6v10zcbn19bwg9b9sygrx-source`


### Notify maintainers

@chewblacka
@rafaelrc7 
@herberteuler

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
GitHub: https://github.com/NixOS/nixpkgs/issues/376429
