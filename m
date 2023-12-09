From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `libnvidia-pkcs11.so` missing RPATH entry for `libcrypto.so.1.1`
Date: Sat, 09 Dec 2023 05:01:54 +0000
Message-ID: <273064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273064
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The RPATH of `libnvidia-pkcs11.so`, as installed by the standard nvidia package (`pkgs.linuxPackages.nvidia_x11.out`) in nixos 23.11, has no entry for `libcrypto.so.1.1`, causing it to fail if anyone actually used that particular interface.

### Steps To Reproduce
Steps to reproduce the behavior:
```
$ ldd /run/opengl-driver/lib/libnvidia-pkcs11.so
	linux-vdso.so.1 (0x00007ffc75dd6000)
	libcrypto.so.1.1 => not found
```
### Expected behavior
The nvidia package should set proper RPATHs on the installed libraries.

### Additional context
I ran into this because I was trying to clean up the steam package of issues, and steam's `pressure-vessel` does a lot of sanity checking of its environment and reported the issue from inside the FHS environment.

### Notify maintainers
@jonringer @kiskae @edwtjo

### Metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.64, NixOS, 23.11 (Tapir), 23.11.20231202.933d7dc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/etc/nix/path/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/273064
