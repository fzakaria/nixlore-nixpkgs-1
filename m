From: "lexbailey" <lexbailey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xpra: libfakexinerama fails to find appropriate glibc version
Date: Wed, 09 Jul 2025 10:13:13 +0000
Message-ID: <423737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423737
X-GitHub-Login: lexbailey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

when launching an application in an xpra session, any application that needs libxinerama will fail if the system's glibc is too old

### Steps to reproduce

install xpra, start a session, attempt to start some gui application (I tried gnome-terminal, gnome-calculator, etc) and see that it does not load.

### Expected behaviour

the app should load

### Screenshots

_No response_

### Relevant log output

```console
/usr/bin/gnome-terminal: /lib64/libc.so.6: version `GLIBC_2.33' not found (required by /nix/store/a3slqm7k6fz5a2zy5i4kl4a46v0k6cf6-libfakeXinerama-0.1.0/lib/libXinerama.so.1)
```

### Additional context

Host is Rocky Linux 8.10

Lots of discussion on this topic already on this xpra github issue: https://github.com/Xpra-org/xpra/issues/4616

The dev suggests that fakexinerama shouldn't be included in the package at all...

> This is a bug in the nix package: xpra no longer uses libXinerama at all since version 6.0: https://github.com/Xpra-org/xpra/commit/5cfc9c21fd90d6d5923d399985f9c1c62bdfa4a8

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 4.18.0-553.45.1.el8_10.x86_64, Rocky Linux, 8.10 (Green Obsidian), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.3`
 - channels(root): `"unstable"`
 - nixpkgs: `/nix/store/1sdxl91z4didx5kp75b1ig0r2iqhmkbi-source`

### Notify maintainers

@offlinehacker @numinit @mvnetbiz @lucasew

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
GitHub: https://github.com/NixOS/nixpkgs/issues/423737
