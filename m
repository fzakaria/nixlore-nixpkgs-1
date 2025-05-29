From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: netbsd-headers
Date: Thu, 29 May 2025 22:30:01 +0000
Message-ID: <412190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412190
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

From nixpkgs tree on master 2c646bbc675dd1c5f0da7abcfa5d4c553a3f7121 run:

```
nix build --file . pkgsCross.x86_64-netbsd.hello -L
```

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
> --- includes-sys ---
       > #   install  /nix/store/6j4nq0mgpkxg77a8jvwcy4napvdmfy58-sys-headers-9.2/include/md5.h
       > install -U -l s sys/md5.h /nix/store/6j4nq0mgpkxg77a8jvwcy4napvdmfy58-sys-headers-9.2/include/md5.h
       > #   install  /nix/store/6j4nq0mgpkxg77a8jvwcy4napvdmfy58-sys-headers-9.2/include/sys/soundcard.h
       > install -U -l s ../soundcard.h /nix/store/6j4nq0mgpkxg77a8jvwcy4napvdmfy58-sys-headers-9.2/include/sys/soundcard.h
       > Running phase: fixupPhase
       > shrinking RPATHs of ELF executables and libraries in /nix/store/6j4nq0mgpkxg77a8jvwcy4napvdmfy58-sys-headers-9.2
       > checking for references to /build/ in /nix/store/6j4nq0mgpkxg77a8jvwcy4napvdmfy58-sys-headers-9.2...
       > patching script interpreter paths in /nix/store/6j4nq0mgpkxg77a8jvwcy4napvdmfy58-sys-headers-9.2
       > ERROR: noBrokenSymlinks: the symlink /nix/store/6j4nq0mgpkxg77a8jvwcy4napvdmfy58-sys-headers-9.2/include/sys/soundcard.h points to a missing target: /nix/store/6j4nq0mgpkxg77a8jvwcy4napvdmfy58-sys-headers-9.2/include/soundcard.h
       > ERROR: noBrokenSymlinks: found 1 dangling symlinks, 0 reflexive symlinks and 0 unreadable symlinks
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.30, NixOS, 25.11 (Xantusia), 25.11.20250527.4faa5f5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.30.0`
 - nixpkgs: `/nix/store/7z0c39jdpwfp86vbibi8q2l0pa22y77s-source`

### Notify maintainers

netbsd packages don't seem to have `meta.maintainers` set. Pinging @Ericson2314, @alyssais as they touched netbsd stuff in a non-trivial way recently.

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/412190
