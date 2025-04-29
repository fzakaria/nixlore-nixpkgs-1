From: "asappia-tii" <asappia-tii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openssl: Patch fails when building on aarch64-linux
Date: Tue, 29 Apr 2025 10:04:42 +0000
Message-ID: <402788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402788
X-GitHub-Login: asappia-tii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

I wanted to update nixos-24.11 from commit 394571358ce82dff7411395829aa6a3aad45b907 to commit 26245db0cb552047418cfcef9a25da91b222d6c7

old commit openssl compiles fine. (compile a single flake that uses openssl as dependency)

New commit gacve me this error:

`
error: builder for '/nix/store/6s8xl0jjpjc894lmxdpkpdx3jband1vg-openssl-3.3.2.drv' failed with exit code 1;
       last 23 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/f343xq2wzzlmgr0zmmm4n89bahpa9wv1-openssl-3.3.3.tar.gz
       > source root is openssl-3.3.3
       > setting SOURCE_DATE_EPOCH to timestamp 1739284416 of file openssl-3.3.3/util/write-man-symlinks
       > Running phase: patchPhase
       > applying patch /nix/store/sq4h6bqjx12v9whvm65pjss25hg1538q-nix-ssl-cert-file.patch
       > patching file crypto/x509/by_file.c
       > applying patch /nix/store/cklrwbwi889pp2fdsswdjvn12sdy5i5j-openssl-disable-kernel-detection.patch
       > patching file Configure
       > Hunk #1 succeeded at 1776 with fuzz 1 (offset 62 lines).
       > applying patch /nix/store/yk1sqyhb757qc8s0kp0i9wy10v2vq8y7-use-etc-ssl-certs.patch
       > patching file include/internal/common.h
       > applying patch /nix/store/rk5zxdhchn1399yi84s0q7zalppw3y8i-0001-openssl-CVE-2024-9143.patch
       > patching file crypto/bn/bn_gf2m.c
       > Reversed (or previously applied) patch detected!  Assume -R? [n]
       > Apply anyway? [n]
       > Skipping patch.
       > 3 out of 3 hunks ignored -- saving rejects to file crypto/bn/bn_gf2m.c.rej
       > patching file test/ec_internal_test.c
       > Reversed (or previously applied) patch detected!  Assume -R? [n]
       > Apply anyway? [n]
       > Skipping patch.
       > 2 out of 2 hunks ignored -- saving rejects to file test/ec_internal_test.c.rej
       For full logs, run 'nix log /nix/store/6s8xl0jjpjc894lmxdpkpdx3jband1vg-openssl-3.3.2.drv'.
`

### Steps to reproduce

update nixos-24.11 from commit 394571358ce82dff7411395829aa6a3aad45b907 to commit 26245db0cb552047418cfcef9a25da91b222d6c7

and compile openssl for aarch64-linux (compile a single flake that uses openssl as dependency)

### Expected behaviour

complete compilation of openssl

### Screenshots

_No response_

### Relevant log output

```console
$ nix log /nix/store/6s8xl0jjpjc894lmxdpkpdx3jband1vg-openssl-3.3.2.drv|cat
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/f343xq2wzzlmgr0zmmm4n89bahpa9wv1-openssl-3.3.3.tar.gz
source root is openssl-3.3.3
setting SOURCE_DATE_EPOCH to timestamp 1739284416 of file openssl-3.3.3/util/write-man-symlinks
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/sq4h6bqjx12v9whvm65pjss25hg1538q-nix-ssl-cert-file.patch
patching file crypto/x509/by_file.c
applying patch /nix/store/cklrwbwi889pp2fdsswdjvn12sdy5i5j-openssl-disable-kernel-detection.patch
patching file Configure
Hunk #1 succeeded at 1776 with fuzz 1 (offset 62 lines).
applying patch /nix/store/yk1sqyhb757qc8s0kp0i9wy10v2vq8y7-use-etc-ssl-certs.patch
patching file include/internal/common.h
applying patch /nix/store/rk5zxdhchn1399yi84s0q7zalppw3y8i-0001-openssl-CVE-2024-9143.patch
patching file crypto/bn/bn_gf2m.c
Reversed (or previously applied) patch detected!  Assume -R? [n] 
Apply anyway? [n] 
Skipping patch.
3 out of 3 hunks ignored -- saving rejects to file crypto/bn/bn_gf2m.c.rej
patching file test/ec_internal_test.c
Reversed (or previously applied) patch detected!  Assume -R? [n] 
Apply anyway? [n] 
Skipping patch.
2 out of 2 hunks ignored -- saving rejects to file test/ec_internal_test.c.rej
```

### Additional context

_No response_

### System metadata

nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.87, NixOS, 24.11 (Vicuna), 24.11.717196.9684b53175fc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - channels(root): `"nixos-24.11, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/402788
