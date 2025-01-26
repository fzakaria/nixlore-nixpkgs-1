From: "martinvonwittich" <martinvonwittich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pgloader: man page missing
Date: Sun, 26 Jan 2025 17:03:46 +0000
Message-ID: <377042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377042
X-GitHub-Login: martinvonwittich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

I've added `pgloader` to my `environment.systemPackages`. `pgloader` itself works, but the man page is not installed:

```
martin@desktop ~ % man pgloader
No manual entry for pgloader
martin@desktop ~ % man -k pgloader
pgloader: nothing appropriate.
```

Upstream seems to provide one (https://github.com/dimitri/pgloader/blob/70f355767018cc1d2770948563100b328fcc3f26/Makefile#L243), so this is likely just a missing `install` command in the derivation.

### Steps to reproduce

Run `nix-shell -p pgloader` to install `pgloader`, and then attempt to read the man page with `man pgloader`.

### Expected behaviour

Man page should be installed

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
martin@desktop ~ % nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.72, NixOS, 24.11 (Vicuna), 24.11.20250123.035f8c0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `""`
 - nixpkgs: `/nix/store/n1hshh978rylg6m6p8si83s8vks1xqbc-source`
```

### Notify maintainers

@mguentner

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
GitHub: https://github.com/NixOS/nixpkgs/issues/377042
