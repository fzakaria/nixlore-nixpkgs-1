From: "nioncode" <nioncode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildFHSUserEnv: cannot run 32 bit binary, misses /lib/ld-linux.so.2
Date: Tue, 22 Apr 2025 18:55:29 +0000
Message-ID: <400908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400908
X-GitHub-Login: nioncode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

I recently updated an old system to nixos-24.11 and since then my FHSuserEnv broke, since it cannot run my custom compiler toolchain anymore, which is a 32 bit gcc based toolchain.

Running gcc says:
```sh
../../toolchain/linux/bin/gcc --help
bash: ../../toolchain/linux/bin/gcc: cannot execute: required file not found
```
Inspecting the file:
```sh
file ../../toolchain/linux/bin/gcc
../../toolchain/linux/bin/gcc: ELF 32-bit LSB executable, Intel 80386, version 1 (SYSV), dynamically linked, interpreter /lib/ld-linux.so.2, for GNU/Linux 2.6.32, BuildID[sha1]=0ecac2b21d65131004478cab287ceda3fc0f4190, stripped
```
And indeed, the ld at `/lib/ld-linux.so.2` is missing in the env.

When switching to the old `buildFHSEnvChroot`, everything works fine.

### Steps to reproduce

Failing nix-shell:
```
{ pkgs ? import <nixpkgs> {} }:

(pkgs.buildFHSEnv {
  name = "fhs-test";
  multiPkgs = pkgs: with pkgs;
    [
      gcc
      gnumake
      zlib
    ];
}).env
```
```
../../toolchain/linux/bin/gcc --help
bash: ../../toolchain/linux/bin/gcc: cannot execute: required file not found

file /lib/ld-linux.so.2
/lib/ld-linux.so.2: cannot open `/lib/ld-linux.so.2' (No such file or directory)
```
Working nix-shell:
```
{ pkgs ? import <nixpkgs> {} }:

(pkgs.buildFHSEnvChroot {
  name = "fhs-test";
  multiPkgs = pkgs: with pkgs;
    [
      gcc
      gnumake
      zlib
    ];
}).env
```
```
file /lib/ld-linux.so.2 
/lib/ld-linux.so.2: symbolic link to /nix/store/3h3bw66k7w99i37zsj63iwf0jrpk9cls-fhs-test-usr-target/lib/32/ld-linux.so.2
```
### Expected behaviour

buildFHSEnv should build a working env

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.82, NixOS, 24.11 (Vicuna), 24.11.715596.95600680c021`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos-24.11"`
 - channels(nion): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

Didn't know who to tag, maybe @K900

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
GitHub: https://github.com/NixOS/nixpkgs/issues/400908
