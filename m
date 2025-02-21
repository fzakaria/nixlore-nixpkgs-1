From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unreproducible Package: arandr
Date: Fri, 21 Feb 2025 09:18:11 +0000
Message-ID: <383869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383869
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs Revision

2ff53fe64443980e139eaa286017f53f88336dd0

### Introduction

Building arandr multiple times does not yield bit-by-bit identical
results, complicating the detection of Continuous Integration (CI) breaches. For
more information on this issue, visit [reproducible-builds.org](https://reproducible-builds.org/).

Fixing bit-by-bit reproducibility also has additional advantages, such as
avoiding hard-to-reproduce bugs, making content-addressed storage more effective
and reducing rebuilds in such systems.

### Steps to reproduce

### 1. Build the package

This step will build the package. Specific arguments are passed to the command
to keep the build artifacts so we can compare them in case of differences.

Execute the following command:
```
nix-build '<nixpkgs>' -A arandr && nix-build '<nixpkgs>' -A arandr --check --keep-failed
```
Or using the new command line style:
```
nix build nixpkgs#arandr && nix build nixpkgs#arandr --rebuild --keep-failed
```
### 2. Compare the build artifacts

If the previous command completes successfully, no differences were found and
there's nothing to do, builds are reproducible.
If it terminates with the error message `error: derivation '<X>' may not be
deterministic: output '<Y>' differs from '<Z>'`, use `diffoscope` to investigate
the discrepancies between the two build outputs. You may need to add the
`--exclude-directory-metadata recursive` option to ignore files and directories
metadata (*e.g. timestamp*) differences.
```
nix run nixpkgs#diffoscopeMinimal -- --exclude-directory-metadata recursive <Y> <Z>
```
### 3. Examine the build log

To examine the build log, use:
```
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A arandr)
```
Or with the new command line style:
```
nix log $(nix path-info --derivation nixpkgs#arandr)
```
### Diffoscope log
```console
--- /nix/store/jz21avhy69vffssbn4s5i24j7vhblh14-arandr-0.1.11
+++ /nix/store/jz21avhy69vffssbn4s5i24j7vhblh14-arandr-0.1.11.check
│   --- /nix/store/jz21avhy69vffssbn4s5i24j7vhblh14-arandr-0.1.11/lib
├── +++ /nix/store/jz21avhy69vffssbn4s5i24j7vhblh14-arandr-0.1.11.check/lib
│ │   --- /nix/store/jz21avhy69vffssbn4s5i24j7vhblh14-arandr-0.1.11/lib/python3.12
│ ├── +++ /nix/store/jz21avhy69vffssbn4s5i24j7vhblh14-arandr-0.1.11.check/lib/python3.12
│ │ │   --- /nix/store/jz21avhy69vffssbn4s5i24j7vhblh14-arandr-0.1.11/lib/python3.12/site-packages
│ │ ├── +++ /nix/store/jz21avhy69vffssbn4s5i24j7vhblh14-arandr-0.1.11.check/lib/python3.12/site-packages
│ │ │ │   --- /nix/store/jz21avhy69vffssbn4s5i24j7vhblh14-arandr-0.1.11/lib/python3.12/site-packages/arandr-0.1.11.dist-info
│ │ │ ├── +++ /nix/store/jz21avhy69vffssbn4s5i24j7vhblh14-arandr-0.1.11.check/lib/python3.12/site-packages/arandr-0.1.11.dist-info
│ │ │ │ │   --- /nix/store/jz21avhy69vffssbn4s5i24j7vhblh14-arandr-0.1.11/lib/python3.12/site-packages/arandr-0.1.11.dist-info/RECORD
│ │ │ │ ├── +++ /nix/store/jz21avhy69vffssbn4s5i24j7vhblh14-arandr-0.1.11.check/lib/python3.12/site-packages/arandr-0.1.11.dist-info/RECORD
│ │ │ │ │ @@ -1,10 +1,10 @@
│ │ │ │ │  ../../../share/applications/arandr.desktop,sha256=T_ZVObB5DdUWTePyklhgq50JL_zXMrYkWp3OBVzeqZU,210
│ │ │ │ │ -../../../share/man/man1/arandr.1.gz,sha256=XP8UGJKIaVi05V_XKpraccueqzqIIQZqtnc08Vu4M5w,706
│ │ │ │ │ -../../../share/man/man1/unxrandr.1.gz,sha256=p-GW_Tqbn6HcDOLUcZ4t_wPP5m2a0eWsQatCKfMncUY,613
│ │ │ │ │ +../../../share/man/man1/arandr.1.gz,sha256=W3aPdqyxXph7wG7sV4RG9pKF7NvKFG7KvCTv4VAHk-A,706
│ │ │ │ │ +../../../share/man/man1/unxrandr.1.gz,sha256=Ox-M45xq0CpLKQb7k2mY5zko6a7rwPINAgPXcuzC1GM,613
│ │ │ │ │  ../../../bin/arandr,sha256=b_ANsf4QGwfInNd1V5PPkgtkjOvYkr1tlkeWNSCN3jg,1464
│ │ │ │ │  ../../../bin/unxrandr,sha256=E9c5h8TphOJDjHrwb5P2iNkz0qNOUtamFx6kAf0xXEs,1184
│ │ │ │ │  screenlayout/__init__.py,sha256=47DEQpj8HBSa-_TImW-5JCeuQeRkm5NMpJWZG3hSuFU,0
│ │ │ │ │  screenlayout/auxiliary.py,sha256=nl0NiSu42LaKnaN-5xyt4Ux7sxhu_XF0b955-2ZPJfI,4639
│ │ │ │ │  screenlayout/demo.py,sha256=wVwGTAYqvirIwlIQIT8S0jKIArBRecx3lzT2D3p6NB8,1599
│ │ │ │ │  screenlayout/gui.py,sha256=egduimcS-sLT2jZC2dKgVJjZlGYzfW87QQcvc0vG_xE,11444
│ │ │ │ │  screenlayout/i18n.py,sha256=awuyx3E3-HwTS4wtAV8diGsfdeoGHtjoUm3H6Wk_ziU,330
│   --- /nix/store/jz21avhy69vffssbn4s5i24j7vhblh14-arandr-0.1.11/share
├── +++ /nix/store/jz21avhy69vffssbn4s5i24j7vhblh14-arandr-0.1.11.check/share
│ │   --- /nix/store/jz21avhy69vffssbn4s5i24j7vhblh14-arandr-0.1.11/share/man
│ ├── +++ /nix/store/jz21avhy69vffssbn4s5i24j7vhblh14-arandr-0.1.11.check/share/man
│ │ │   --- /nix/store/jz21avhy69vffssbn4s5i24j7vhblh14-arandr-0.1.11/share/man/man1
│ │ ├── +++ /nix/store/jz21avhy69vffssbn4s5i24j7vhblh14-arandr-0.1.11.check/share/man/man1
│ │ │ │   --- /nix/store/jz21avhy69vffssbn4s5i24j7vhblh14-arandr-0.1.11/share/man/man1/arandr.1.gz
│ │ │ ├── +++ /nix/store/jz21avhy69vffssbn4s5i24j7vhblh14-arandr-0.1.11.check/share/man/man1/arandr.1.gz
│ │ │ │ ├── filetype from file(1)
│ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ +gzip compressed data, was "arandr.1", last modified: Fri Feb 21 09:13:00 2025, max compression
│ │ │ │ │ -gzip compressed data, was "arandr.1", last modified: Wed Jan 29 22:09:09 2025, max compression
│ │ │ │   --- /nix/store/jz21avhy69vffssbn4s5i24j7vhblh14-arandr-0.1.11/share/man/man1/unxrandr.1.gz
│ │ │ ├── +++ /nix/store/jz21avhy69vffssbn4s5i24j7vhblh14-arandr-0.1.11.check/share/man/man1/unxrandr.1.gz
│ │ │ │ ├── filetype from file(1)
│ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ +gzip compressed data, was "unxrandr.1", last modified: Fri Feb 21 09:13:00 2025, max compression
│ │ │ │ │ -gzip compressed data, was "unxrandr.1", last modified: Wed Jan 29 22:09:09 2025, max compression
```
### Notify maintainers

@gepbird
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%226.topic%3A+reproducible+builds%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/383869
