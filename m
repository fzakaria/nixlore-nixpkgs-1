From: "ulahello" <ulahello@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gnat14Packages.gnatprove
Date: Fri, 16 May 2025 02:38:15 +0000
Message-ID: <407510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407510
X-GitHub-Login: ulahello
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

1. Attempt to build `gnat14Packages.gnatprove` 

```console
$ nix-shell -p gnat14Packages.gnatprove
this derivation will be built:
  /nix/store/r99ch33w5qix42n8d255ad2v0i0ijkz6-gnatprove-fsf-14_2024-01-11.drv
building '/nix/store/r99ch33w5qix42n8d255ad2v0i0ijkz6-gnatprove-fsf-14_2024-01-11.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/lhl3p6yzb5sfcvg6sl02fk2q3yfflqsm-source
source root is source
Running phase: patchPhase
applying patch /nix/store/n5s6s3fvw73qcql0gsgh8mfcjj1zmwyd-0001-fix-install.patch
patching file Makefile
applying patch /nix/store/rizb21j3frn4gs1z4yms2fkxzk9cslnj-0002-mute-aarch64-warnings.patch
patching file src/counterexamples/ce_parsing.adb
tar: gcc-14.2.1.20250322/gcc/ada: Not found in archive
tar: Exiting with failure status due to previous errors
error: builder for '/nix/store/r99ch33w5qix42n8d255ad2v0i0ijkz6-gnatprove-fsf-14_2024-01-11.drv' failed with exit code 2;
       last 10 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/lhl3p6yzb5sfcvg6sl02fk2q3yfflqsm-source
       > source root is source
       > Running phase: patchPhase
       > applying patch /nix/store/n5s6s3fvw73qcql0gsgh8mfcjj1zmwyd-0001-fix-install.patch
       > patching file Makefile
       > applying patch /nix/store/rizb21j3frn4gs1z4yms2fkxzk9cslnj-0002-mute-aarch64-warnings.patch
       > patching file src/counterexamples/ce_parsing.adb
       > tar: gcc-14.2.1.20250322/gcc/ada: Not found in archive
       > tar: Exiting with failure status due to previous errors
       For full logs, run:
         nix log /nix/store/r99ch33w5qix42n8d255ad2v0i0ijkz6-gnatprove-fsf-14_2024-01-11.drv
```

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/296953173

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/lhl3p6yzb5sfcvg6sl02fk2q3yfflqsm-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/n5s6s3fvw73qcql0gsgh8mfcjj1zmwyd-0001-fix-install.patch
patching file Makefile
applying patch /nix/store/rizb21j3frn4gs1z4yms2fkxzk9cslnj-0002-mute-aarch64-warnings.patch
patching file src/counterexamples/ce_parsing.adb
tar: gcc-14.2.1.20250322/gcc/ada: Not found in archive
tar: Exiting with failure status due to previous errors
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.28, NixOS, 25.05 (Warbler), 25.05pre797896.d89fc19e405c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/r0b5iy5x3s7vwj3fsf0v1snm19qi65m6-nixos/nixos`

### Notify maintainers


@jiegec 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/407510
