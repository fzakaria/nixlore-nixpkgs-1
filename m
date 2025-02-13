From: "stefano-m" <stefano-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: llvm_18 (patch has hash mismatch)
Date: Thu, 13 Feb 2025 12:41:57 +0000
Message-ID: <381739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381739
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Steps to reproduce

When trying to build llvm_18 from source, a patch fails to download due to hash mismatch.

The error given is:

      error: hash mismatch in fixed-output derivation
      '/nix/store/qy8pc4jrjm8hzyvzxr0pwdy4jb0aixvh-1e8df9e85a1ff213e5868bd822877695f27504ad.patch.drv':
         specified: sha256-EX+PYGicK73lsL/J0kSZ4S5y1/NHIclBddhsnV6NPPI=
         got:       sha256-ohjgqbgwNSazhVHaiD3bwIoIJRA635Q3tko3GxmP27M=

This happens when nix attempts to download the patch introduced by 92f4286cd892b29b594c76193e76e8e3f3583da3


### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: hash mismatch in fixed-output derivation
  '/nix/store/qy8pc4jrjm8hzyvzxr0pwdy4jb0aixvh-1e8df9e85a1ff213e5868bd822877695f27504ad.patch.drv':
     specified: sha256-EX+PYGicK73lsL/J0kSZ4S5y1/NHIclBddhsnV6NPPI=
     got:       sha256-ohjgqbgwNSazhVHaiD3bwIoIJRA635Q3tko3GxmP27M=
```

### Additional context

I get this error when I try to rebuild NixOS on i386 (I have to build everything from source) as llvm is a dependency for systems

`nix why-depends` shows:

```
└───/nix/store/cxd17rg1qnian1m2lhmxybma17c4iyri-systemd-256.10.drv
    └───/nix/store/ww3fs24dx1l0328yrysbm85b3z42kzpb-llvm-18.1.8.drv
        └───/nix/store/qy8pc4jrjm8hzyvzxr0pwdy4jb0aixvh-1e8df9e85a1ff213e5868bd822877695f27504ad.patch.drv
```

### System metadata

ssh eee nix-info -m
 - system: `"i686-linux"`
 - host os: `Linux 6.6.71, NixOS, 24.11 (Vicuna), 24.11.20250112.635e887`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `not found`


### Notify maintainers

@Ma27 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/381739
