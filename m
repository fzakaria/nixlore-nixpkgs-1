From: "vorontsov-amd" <vorontsov-amd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zerotierone: error during package installation
Date: Sun, 02 Mar 2025 18:40:53 +0000
Message-ID: <386447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386447
X-GitHub-Login: vorontsov-amd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

While I am trying to install zerotierone the following error appears:

```
this derivation will be built:
  /nix/store/q9pdvw8k5ly5hhh54r2a75h3xjlcaswy-zerotierone-1.14.0.drv
building '/nix/store/q9pdvw8k5ly5hhh54r2a75h3xjlcaswy-zerotierone-1.14.0.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/hn7r4qlaavmkfi5x5svc56d0wnfd1sv9-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
applying patch /nix/store/pmbwqbi31dijhkkglh4n39nkpybsxwp9-f9c6ee0181acb1b77605d9a4e4106ac79aaacca3.patch
patching file make-mac.mk
Hunk #1 FAILED at 1.
1 out of 1 hunk FAILED -- saving rejects to file make-mac.mk.rej
error: builder for '/nix/store/q9pdvw8k5ly5hhh54r2a75h3xjlcaswy-zerotierone-1.14.0.drv' failed with exit code 1;
       last 10 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/hn7r4qlaavmkfi5x5svc56d0wnfd1sv9-source
       > source root is source
       > Executing cargoSetupPostUnpackHook
       > Finished cargoSetupPostUnpackHook
       > Running phase: patchPhase
       > applying patch /nix/store/pmbwqbi31dijhkkglh4n39nkpybsxwp9-f9c6ee0181acb1b77605d9a4e4106ac79aaacca3.patch
       > patching file make-mac.mk
       > Hunk #1 FAILED at 1.
       > 1 out of 1 hunk FAILED -- saving rejects to file make-mac.mk.rej
       For full logs, run 'nix log /nix/store/q9pdvw8k5ly5hhh54r2a75h3xjlcaswy-zerotierone-1.14.0.drv'.
```

nix log /nix/store/q9pdvw8k5ly5hhh54r2a75h3xjlcaswy-zerotierone-1.14.0.drv:

```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/hn7r4qlaavmkfi5x5svc56d0wnfd1sv9-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/pmbwqbi31dijhkkglh4n39nkpybsxwp9-f9c6ee0181acb1b77605d9a4e4106ac79aaacca3.patch
patching file make-mac.mk
Hunk #1 FAILED at 1.
1 out of 1 hunk FAILED -- saving rejects to file make-mac.mk.rej
```

patch:

```
--- a/make-mac.mk
+++ b/make-mac.mk
@@ -1,8 +1,8 @@
 CC=clang
 CXX=clang++
-TOPDIR=$(shell PWD)
+TOPDIR=$(shell pwd)

-INCLUDES=-I$(shell PWD)/rustybits/target -isystem $(TOPDIR)/ext  -I$(TOPDIR)/ext/prometheus-cpp-lite-1.0/core/include -I$(TOPDIR)/ext-prometheus-cpp-lite-1.0/3rdparty/http-client-lite/include -I$(TOPDIR)/ext/prometheus-cpp-lite-1.0/simpleapi/include
+INCLUDES=-I$(shell pwd)/rustybits/target -isystem $(TOPDIR)/ext  -I$(TOPDIR)/ext/prometheus-cpp-lite-1.0/core/include -I$(TOPDIR)/ext-prometheus-cpp-lite-1.0/3rdparty/http-client-lite/include -I$(TOPDIR)/ext/prometheus-cpp-lite-1.0/simpleapi/include
 DEFS=
 LIBS=
 ARCH_FLAGS=-arch x86_64 -arch arm64
```

### Steps to reproduce

```sh
NIXPKGS_ALLOW_UNFREE=1 nix-shell --pure -p zerotierone
```

### Expected behaviour

Successful installation of zerotierone

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

This is the first issue that I am submitting to nixpkgs. If there is anything missing in this issue please let me know. Thanks!

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.64, NixOS, 24.11 (Vicuna), 24.11.20250301.5ef6c42`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/0lwqaba7igk30b9xw4q9g5ncmr13s08v-source`

### Notify maintainers

@sjmackenzie 
@zimbatm 
@ehmry 
@obadz 
@danielfullmer 
@Mic92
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
GitHub: https://github.com/NixOS/nixpkgs/issues/386447
