From: "noiioiu" <noiioiu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: util-linux: bash completion for `mount` is broken
Date: Tue, 08 Jul 2025 05:57:34 +0000
Message-ID: <423409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423409
X-GitHub-Login: noiioiu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Typing `mount -t` followed by tab results in the following error:

```
mount -t ls: cannot access '/lib/modules/6.12.32/kernel/fs': No such file or directory
```

This is because the completion function `_mount_module()` uses the path `/lib/modules/$(uname -r)/kernel/fs` which does not exist on NixOS.

### Steps to reproduce

In an interactive bash shell on NixOS, type `mount -t` followed by tab.

### Expected behaviour

It should output a list of filesystem types.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.32, NixOS, 25.05 (Warbler), 25.05.805252.b43c397f6c21`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(user): `""`
 - channels(root): `"nixos-25.05, unstable"`
 - nixpkgs: `/nix/store/q0b32kq4djk8iz4bs93hkz3ldrnbvfbb-nixos-25.05/nixos`

### Notify maintainers


@numinit 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/423409
