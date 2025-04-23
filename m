From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nix - Could not generate cflags for libblake3
Date: Wed, 23 Apr 2025 13:12:16 +0000
Message-ID: <401117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401117
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Please select a version.

### Steps to reproduce

`nix` is broken with latest master:
```
nix-build -A nix
```
### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output
```console
> libutil| Project name: nix-util
       > libutil| Project version: 2.28.2
       > libutil| C++ compiler for the host machine: g++ (gcc 14.2.1 "g++ (GCC) 14.2.1 20250322")
       > libutil| C++ linker for the host machine: g++ ld.bfd 2.44
       > libutil| Checking for function "posix_fallocate" : YES
       > libutil| Found pkg-config: YES (/nix/store/bbp56ai8w43xkfisar83h37imjdlcx6r-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
       > libutil| Found CMake: /nix/store/ad4c8nx2lkjs4zq0sj9jdpn7w45v9ccs-cmake-3.31.6/bin/cmake (3.31.6)
       > libutil| Run-time dependency libblake3 found: NO (tried cmake)
       >
       > src/libutil/meson.build:51:9: ERROR: Dependency lookup for libblake3 with method 'pkgconfig' failed: Could not generate cflags for libblake3:
       > Package tbb was not found in the pkg-config search path.
       > Perhaps you should add the directory containing `tbb.pc'
       > to the PKG_CONFIG_PATH environment variable
       > Package 'tbb', required by 'libblake3', not found
       >
       >
       > A full log can be found at /build/source/build/meson-logs/meson-log.txt
       For full logs, run 'nix log /nix/store/7djhspm97afl801zi8argpz392l10z2d-nix-2.28.2.dr
```
### Additional context

Git bisect found following commit:
```
commit d7afeaea8ae76ffadf5da4e587454d238a1cd8a6
Author: silvanshade <silvanshade@users.noreply.github.com>
Date:   Sun Apr 20 18:40:25 2025 -0600

    libblake3: 1.8.0 -> 1.8.2

 pkgs/by-name/li/libblake3/package.nix | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.83, NixOS, 24.11 (Vicuna), 24.11.20250412.26d499f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - channels(root): `"nixos-23.05, nixos-hardware"`
 - channels(imincik): `"home-manager-23.05.tar.gz, nixos-23.05"`
 - nixpkgs: `/nix/store/qjmsdak7fhqc7pi922i2mgm45f7af9h8-sourc

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/401117
