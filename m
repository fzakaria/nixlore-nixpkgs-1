From: "Daru-san" <Daru-san@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: Openbabel
Date: Tue, 09 Jul 2024 05:03:41 +0000
Message-ID: <325741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325741
X-GitHub-Login: Daru-san
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build openbabel or any package that depends on it, i.e Kalzium

### Build log
```
┏━ 1 Errors: 
 ⋮ 
┃        > -- Set non-toolchain portion of runtime path of "/nix/store/h7kpjljvzr2zhy06jr1sz5p5wlslyl0d-openbabel-unstable-06-12-23/bin/obspectrophore" to "/nix/store
/h7kp…
┃        > -- Installing: /nix/store/h7kpjljvzr2zhy06jr1sz5p5wlslyl0d-openbabel-unstable-06-12-23/bin/obrms
┃        > -- Set non-toolchain portion of runtime path of "/nix/store/h7kpjljvzr2zhy06jr1sz5p5wlslyl0d-openbabel-unstable-06-12-23/bin/obrms" to "/nix/store/h7kpjljv
zr2zh…
┃        > -- Installing: /nix/store/h7kpjljvzr2zhy06jr1sz5p5wlslyl0d-openbabel-unstable-06-12-23/bin/roundtrip
┃        > -- Set non-toolchain portion of runtime path of "/nix/store/h7kpjljvzr2zhy06jr1sz5p5wlslyl0d-openbabel-unstable-06-12-23/bin/roundtrip" to "/nix/store/h7kp
jljvz…
┃        > CMake Error at scripts/cmake_install.cmake:60 (file):
┃        >   file cannot create directory: /openbabel.  Maybe need administrative
┃        >   privileges.
┃        > Call Stack (most recent call first):
┃        >   cmake_install.cmake:115 (include)
┃        >
┃        > 
┃        > make: *** [Makefile:110: install] Error 1
┃        For full logs, run 'nix log /nix/store/hqmxz2my2zb8bpfkap7hw9afx2xwfv52-openbabel-unstable-06-12-23.drv'.

```
### Additional context

The issue seems to have appeared in the most recent push to nixos-unstable, it seems to be an issue with the openbabel dependency

### Notify maintainers

@danielbarter

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.8-cachyos, NixOS, 24.11 (Vicuna), 24.11.20240708.655a58a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.23.2`
 - nixpkgs: `/nix/store/dk2rpyb6ndvfbf19bkb2plcz5y3k8i5v-source`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/325741
