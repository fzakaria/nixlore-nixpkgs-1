From: "jeremybernstein" <jeremybernstein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: darwin-system-25.11: throws errors with latest nix-darwin
Date: Fri, 11 Jul 2025 11:36:18 +0000
Message-ID: <424291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424291
X-GitHub-Login: jeremybernstein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Something changed recently in `darwin-system-25.11.e04a388` which is causing errors on macOS (`nix-darwin`). Why is `hostname-debian-3.25` necessary?
```
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'darwin-system-25.11.e04a388'
         whose name attribute is located at «github:NixOS/nixpkgs/9b008d60392981ad674e04016d25619281550a9d?narHash=sha256-mgFxAPLWw0Kq%2BC8P3dRrZrOYEQXOtKuYVlo9xvPntt8%3D»/pkgs/stdenv/generic/make-derivation.nix:468:13

       … while evaluating attribute 'activationScript' of derivation 'darwin-system-25.11.e04a388'
         at «github:nix-darwin/nix-darwin/e04a388232d9a6ba56967ce5b53a8a6f713cdfcf?narHash=sha256-HsJM3XLa43WpG%2B665aGEh8iS8AfEwOIQWk3Mke3e7nk%3D»/modules/system/default.nix:89:7:
           88|
           89|       activationScript = cfg.activationScripts.script.text;
             |       ^
           90|

       … while evaluating the option `system.activationScripts.script.text':

       … while evaluating definitions from `/nix/store/hfdckhk2m6azhhdf7msn0nvhvcgzl30y-source/modules/system/activation-scripts.nix':

       … while evaluating the option `system.activationScripts.applications.text':

       … while evaluating definitions from `/nix/store/hfdckhk2m6azhhdf7msn0nvhvcgzl30y-source/modules/system/applications.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Package ‘hostname-debian-3.25’ in /nix/store/1sdxl91z4didx5kp75b1ig0r2iqhmkbi-source/pkgs/by-name/ho/hostname-debian/package.nix:30 is not available on the requested hostPlatform:
         hostPlatform.config = "arm64-apple-darwin"
         package.meta.platforms = [
           "aarch64-linux"
           "i686-linux"
           "loongarch64-linux"
           "m68k-linux"
           "microblaze-linux"
           "microblazeel-linux"
           "mips-linux"
           "mips64-linux"
           "mips64el-linux"
           "mipsel-linux"
           "powerpc64le-linux"
           "riscv32-linux"
           "riscv64-linux"
           "s390-linux"
           "s390x-linux"
           "x86_64-linux"
           "armv5tel-linux"
           "armv6l-linux"
           "armv7a-linux"
           "armv7l-linux"
           "powerpc64-linux"
         ]
         package.meta.badPlatforms = [ ]
       , refusing to evaluate.
```
### Steps to reproduce

My flake.nix files are probably not of much use, but a working config no longer builds/swaps since recent changes. Changing inputs to follow 25.05 gets it working again.

### Expected behaviour

nixpkgs-unstable should have a working darwin-system-25.11 without non-platform deps

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata
```
❯ nix-shell -p nix-info --run "nix-info -m" on
unpacking 'https://flakehub.com/f/DeterminateSystems/nixpkgs-weekly/%2A.tar.gz' into the Git cache...
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'shell'
         whose name attribute is located at /nix/store/25wqidxgjxy2bii879wmkhfrwmiy0gjf-source/pkgs/stdenv/generic/make-derivation.nix:468:13

       … while evaluating attribute '__impureHostDeps' of derivation 'shell'
         at /nix/store/25wqidxgjxy2bii879wmkhfrwmiy0gjf-source/pkgs/stdenv/generic/make-derivation.nix:626:15:
          625|               );
          626|               __impureHostDeps =
             |               ^
          627|                 computedImpureHostDeps

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: undefined variable 'on'
       at «string»:1:118:
            1| {...}@args: with import <nixpkgs> args; (pkgs.runCommandCC or pkgs.runCommand) "shell" { buildInputs = [ (nix-info) (on) ]; } ""
             |                                                                                                                      ^
```
### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/424291
