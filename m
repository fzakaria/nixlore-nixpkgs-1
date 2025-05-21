From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: golly [darwin]
Date: Wed, 21 May 2025 15:36:37 +0000
Message-ID: <409461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409461
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

```
$ NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1 nix build --impure github:NixOS/nixpkgs/1362f7bd36ea54444eab7a88294677e6660fd25a#legacyPackages.x86_64-darwin.golly
```

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: builder for '/nix/store/f72zhj0kqkaqc9g5pfv7q0i613q4ddld-golly-4.3.drv' failed with exit code 2;
       last 14 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/xpixnx2a75vwvr607l3ihx28030f4anz-golly-4.3-src.tar.gz
       > source root is golly-4.3-src/gui-wx
       > setting SOURCE_DATE_EPOCH to timestamp 1716282223 of file "golly-4.3-src/gui-wx/makefile-win"
       > Running phase: patchPhase
       >     pythonlib = wxT(STRINGIFY(/nix/store/g13l84j8gn1fdhl3pzkg2r9ip9jz1hhd-python3-3.12.10/lib/libpython3.so));
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > build flags: SHELL=/nix/store/1ys14sy4jzaclkfrwvnqvid0d8p0lawh-bash-5.2p37/bin/bash -f makefile-gtk ENABLE_SOUND=1 GOLLYDIR=/nix/store/y8k28p2d5bfcmm94hcbzvvs02km46slq-golly-4.3/share/golly
       > mkdir -p ObjGTK
       > g++ -DVERSION=4.3 -DGOLLYDIR="/nix/store/y8k28p2d5bfcmm94hcbzvvs02km46slq-golly-4.3/share/golly" -D_FILE_OFFSET_BITS=64 -D_LARGE_FILES -I../gollybase -O3 -Wall -Wno-non-virtual-dtor -fno-strict-aliasing  -DENABLE_SOUND -c -o ObjGTK/bigint.o ../gollybase/bigint.cpp
       > /nix/store/1ys14sy4jzaclkfrwvnqvid0d8p0lawh-bash-5.2p37/bin/bash: line 1: g++: command not found
       > make: *** [makefile-gtk:141: ObjGTK/bigint.o] Error 127
       For full logs, run:
         nix log /nix/store/f72zhj0kqkaqc9g5pfv7q0i613q4ddld-golly-4.3.drv
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.5.0, macOS 15.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/04bywqz2ys8xscpg7nmmw8ykf3fasgqc-source`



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
GitHub: https://github.com/NixOS/nixpkgs/issues/409461
