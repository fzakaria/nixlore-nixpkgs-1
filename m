From: "alexstaeding" <alexstaeding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gradle: (regression) Commit 8e25027f9900c7837450013bd34aa71ab297cd9f breaks macOS compatibility
Date: Mon, 20 Jan 2025 16:11:13 +0000
Message-ID: <375336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375336
X-GitHub-Login: alexstaeding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

It seems that commit 8e25027f9900c7837450013bd34aa71ab297cd9f causes `systemd-minimal-libs-256.10` to be added, which is obviously not supported on macOS.

I noticed this because my unmodified home.nix failed to build after updating with `nix flake update` today. The gradle package has explicit support for aarch64-darwin. https://search.nixos.org/packages?channel=24.11&show=gradle

### Steps to reproduce

## Working

1. Set `nixpkgs.url = "github:NixOS/nixpkgs/c4bb81edb3cc9481ca2206fad798a0886bbfe96f";` in flake.nix (the parent of the commit with the regression)
2. Put gradle as dependency in home.nix
3. Run `nix flake update` and `home-manager switch`
4. No error

## Regression

1. Set `nixpkgs.url = "github:NixOS/nixpkgs/8e25027f9900c7837450013bd34aa71ab297cd9f";` in flake.nix
2. Run `nix flake update` and `home-manager switch --show-trace`
3.
```
...
while evaluating derivation 'gradle-8.10.2'
...
error: Package ‘systemd-minimal-libs-256.10’ in /nix/store/4dxqkyhkb1hcl6p6mxsrv8nn83wpj7ms-source/pkgs/os-specific/linux/systemd/default.nix:805 is not available on the requested hostPlatform:
hostPlatform.config = "aarch64-apple-darwin"
...
```
4. Remove gradle dependency in home.nix
5. Run `nix flake update` and `home-manager switch`
6. No error

### Expected behaviour

The gradle package should work on macOS

### Screenshots

_No response_

### Relevant log output
```console
… while evaluating derivation 'gradle-8.10.2'
         whose name attribute is located at /nix/store/4dxqkyhkb1hcl6p6mxsrv8nn83wpj7ms-source/pkgs/stdenv/generic/make-derivation.nix:336:7

       … while evaluating attribute 'paths' of derivation 'gradle-8.10.2'
         at /nix/store/4dxqkyhkb1hcl6p6mxsrv8nn83wpj7ms-source/pkgs/development/tools/build-managers/gradle/default.nix:213:7:
          212|
          213|       paths = [
             |       ^
          214|         (makeSetupHook { name = "gradle-setup-hook"; } (concatTextFile {

       … while calling the 'getAttr' builtin
         at <nix/derivation-internal.nix>:44:19:
           43|       value = commonAttrs // {
           44|         outPath = builtins.getAttr outputName strict;
             |                   ^
           45|         drvPath = strict.drvPath;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:34:12:
           33|
           34|   strict = derivationStrict drvAttrs;
             |            ^
           35|

       … while evaluating derivation 'gradle-8.10.2'
         whose name attribute is located at /nix/store/4dxqkyhkb1hcl6p6mxsrv8nn83wpj7ms-source/pkgs/stdenv/generic/make-derivation.nix:336:7

       … while evaluating attribute 'fixupPhase' of derivation 'gradle-8.10.2'
         at /nix/store/4dxqkyhkb1hcl6p6mxsrv8nn83wpj7ms-source/pkgs/development/tools/build-managers/gradle/default.nix:110:7:
          109|
          110|       fixupPhase = let arch = if stdenv.hostPlatform.is64bit then "amd64" else "i386";
             |       ^
          111|       in ''

       … in the condition of the assert statement
         at /nix/store/4dxqkyhkb1hcl6p6mxsrv8nn83wpj7ms-source/lib/customisation.nix:366:17:
          365|       drvPath = assert condition; drv.drvPath;
          366|       outPath = assert condition; drv.outPath;
             |                 ^
          367|     };

       … while evaluating the attribute 'handled'
         at /nix/store/4dxqkyhkb1hcl6p6mxsrv8nn83wpj7ms-source/pkgs/stdenv/generic/check-meta.nix:507:7:
          506|       # or, alternatively, just output a warning message.
          507|       handled =
             |       ^
          508|         (

       … from call site
         at /nix/store/4dxqkyhkb1hcl6p6mxsrv8nn83wpj7ms-source/pkgs/stdenv/generic/check-meta.nix:511:13:
          510|           else if valid == "no" then (
          511|             handleEvalIssue { inherit meta attrs; } { inherit (validity) reason errormsg; }
             |             ^
          512|           )

       … while calling 'handleEvalIssue'
         at /nix/store/4dxqkyhkb1hcl6p6mxsrv8nn83wpj7ms-source/pkgs/stdenv/generic/check-meta.nix:269:38:
          268|
          269|   handleEvalIssue = { meta, attrs }: { reason , errormsg ? "" }:
             |                                      ^
          270|     let

       … while calling the 'throw' builtin
         at /nix/store/4dxqkyhkb1hcl6p6mxsrv8nn83wpj7ms-source/pkgs/stdenv/generic/check-meta.nix:281:8:
          280|         else throw;
          281|     in handler msg;
             |        ^
          282|

       error: Package ‘systemd-minimal-libs-256.10’ in /nix/store/4dxqkyhkb1hcl6p6mxsrv8nn83wpj7ms-source/pkgs/os-specific/linux/systemd/default.nix:805 is not available on the requested hostPlatform:
         hostPlatform.config = "aarch64-apple-darwin"
         package.meta.platforms = [
           "aarch64-linux"
           "armv5tel-linux"
           "armv6l-linux"
           "armv7a-linux"
           "armv7l-linux"
           "i686-linux"
           "x86_64-linux"
           "loongarch64-linux"
           "m68k-linux"
           "mips-linux"
           "mips64-linux"
           "mips64el-linux"
           "mipsel-linux"
           "powerpc64-linux"
           "powerpc64le-linux"
           "riscv32-linux"
           "riscv64-linux"
           "s390-linux"
           "s390x-linux"
         ]
```
### Additional context

Offending commit is cherry-pick of a81011bcc19db1982c28ae207fbc48ec68bcdea8

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.2.0, macOS 15.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `""`
 - nixpkgs: `/nix/store/rml4w5lj8jxsnlddmy0r1bd4389fkdh7-source`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@liff
@lorenzleutgeb
@chayleaf
@FliegendeWurst
@Infinidoge
@tomodachi94
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/375336
