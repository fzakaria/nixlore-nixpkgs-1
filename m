From: "cfhammill" <cfhammill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python311Packages.cupy
Date: Wed, 03 Jul 2024 14:18:37 +0000
Message-ID: <324351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324351
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
```
nix-shell -p '(import <nixpkgs> {
          inherit system;
          config.allowUnfree = true;
          config.cudaSupport = true;
          config.cudaCapabilities = [
            "7.5"
            "8.0"
          ];}).python311Packages.cupy'
```
### Build log

full log: https://gist.github.com/cfhammill/22616c79dfe5a1d19755bf0eb51cfddf

seemingly relevant sections include
```
-------- Configuring Module: cusparselt --------
/build/tmp8adp7qy1/a.cpp:1:10: fatal error: cusparseLt.h: No such file or directory
    1 | #include <cusparseLt.h>
      |          ^~~~~~~~~~~~~~
compilation terminated.
command '/nix/store/mpm3i0sbqc9svfch6a17179fs64dz2kv-gcc-wrapper-13.3.0/bin/g++' failed with exit code 1
```
and
```
Exception: Could not find libcudart_static.a: /nix/store/cmy1ismvlzgw5qjxr6an84kysgfbc3yj-cudatoolkit-joined-11.8/lib64/libcudart_static.a does not exist
```
which is interesting because replacing `lib64` with `lib` in the path above does point to a statically compiled libcudart.

### Notify maintainers

@samuela @SomeoneSerge @hyphon81

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.0-101-generic, Ubuntu, 22.04.3 LTS (Jammy Jellyfish), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/mnt/data/home/HammillC/.nix-defexpr/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/324351
