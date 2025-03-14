From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unreproducible Package: nyan
Date: Fri, 14 Mar 2025 02:18:28 +0000
Message-ID: <389710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389710
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs Revision

bec0a0519b3e8b164f94b17172f29126ea6a8697

### Introduction

Building **nyan** multiple times does not yield bit-by-bit identical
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
nix-build '<nixpkgs>' -A nyan && nix-build '<nixpkgs>' -A nyan --check --keep-failed
```
Or using the new command line style:
```
nix build nixpkgs#nyan && nix build nixpkgs#nyan --rebuild --keep-failed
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
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A nyan)
```
Or with the new command line style:
```
nix log $(nix path-info --derivation nixpkgs#nyan)
```
### Diffoscope log
```console
--- /nix/store/6fnnhk953y5fjj9bbaky69xvjy2h94m2-nyan-0.3.1
+++ /nix/store/6fnnhk953y5fjj9bbaky69xvjy2h94m2-nyan-0.3.1.check
│   --- /nix/store/6fnnhk953y5fjj9bbaky69xvjy2h94m2-nyan-0.3.1/bin
├── +++ /nix/store/6fnnhk953y5fjj9bbaky69xvjy2h94m2-nyan-0.3.1.check/bin
│ │   --- /nix/store/6fnnhk953y5fjj9bbaky69xvjy2h94m2-nyan-0.3.1/bin/nyancat
│ ├── +++ /nix/store/6fnnhk953y5fjj9bbaky69xvjy2h94m2-nyan-0.3.1.check/bin/nyancat
│ │ ├── arm64
│ │ │┄ Format-specific differences are supported for this file format but no file-specific differences were detected; falling back to a binary diff. file(1) reports: Mach-O 64-bit arm64 executable, flags:<NOUNDEFS|DYLDLINK|TWOLEVEL|WEAK_DEFINES|BINDS_TO_WEAK|PIE>
│ │ │ @@ -85,16 +85,16 @@
│ │ │  00000540: 0b00 0000 5000 0000 0000 0000 ac00 0000  ....P...........
│ │ │  00000550: ac00 0000 0800 0000 b400 0000 6000 0000  ............`...
│ │ │  00000560: 0000 0000 0000 0000 0000 0000 0000 0000  ................
│ │ │  00000570: 0000 0000 0000 0000 d066 0100 a300 0000  .........f......
│ │ │  00000580: 0000 0000 0000 0000 0000 0000 0000 0000  ................
│ │ │  00000590: 0e00 0000 2000 0000 0c00 0000 2f75 7372  .... ......./usr
│ │ │  000005a0: 2f6c 6962 2f64 796c 6400 0000 0000 0000  /lib/dyld.......
│ │ │ +000005b0: 1b00 0000 1800 0000 e0e2 106a 8eb1 346f  ...........j..4o
│ │ │ +000005c0: ae2c a2e8 16ff 4327 3200 0000 2000 0000  .,....C'2... ...
│ │ │ -000005b0: 1b00 0000 1800 0000 8ee8 a126 193c 3c89  ...........&.<<.
│ │ │ -000005c0: a833 0297 16f6 a3e1 3200 0000 2000 0000  .3......2... ...
│ │ │  000005d0: 0100 0000 0003 0b00 0003 0b00 0100 0000  ................
│ │ │  000005e0: 0300 0000 0010 ba03 2a00 0000 1000 0000  ........*.......
│ │ │  000005f0: 0000 0000 0000 0000 2800 0080 1800 0000  ........(.......
│ │ │  00000600: 186e 0000 0000 0000 0000 0000 0000 0000  .n..............
│ │ │  00000610: 0c00 0000 6800 0000 1800 0000 0200 0000  ....h...........
│ │ │  00000620: 0003 0000 0000 0100 2f6e 6978 2f73 746f  ......../nix/sto
│ │ │  00000630: 7265 2f36 666e 6e68 6b39 3533 7935 666a  re/6fnnhk953y5fj
│ │ │ @@ -7569,16 +7569,16 @@
│ │ │  0001d900: 0000 0018 0000 0000 fade 0c02 0000 0428  ...............(
│ │ │  0001d910: 0002 0400 0002 0002 0000 0068 0000 0058  ...........h...X
│ │ │  0001d920: 0000 0000 0000 001e 0001 d8f0 2002 000c  ............ ...
│ │ │  0001d930: 0000 0000 0000 0000 0000 0000 0000 0000  ................
│ │ │  0001d940: 0000 0000 0000 0000 0000 0000 0000 0000  ................
│ │ │  0001d950: 0000 0000 0000 c000 0000 0000 0000 0001  ................
│ │ │  0001d960: 6e79 616e 6361 7400 0000 0000 0000 0000  nyancat.........
│ │ │ +0001d970: a5cd 180f 228b 1a53 c285 249d 5f93 0283  ...."..S..$._...
│ │ │ +0001d980: a9a6 6a5b 0858 8c9d 12a7 23db 56a7 1301  ..j[.X....#.V...
│ │ │ -0001d970: 0aa3 98f4 fd79 9967 a684 1c35 d171 aa18  .....y.g...5.q..
│ │ │ -0001d980: a018 eab2 8905 5005 b6c3 77a0 91f0 39f6  ......P...w...9.
│ │ │  0001d990: ad7f acb2 586f c6e9 66c0 04d7 d1d1 6b02  ....Xo..f.....k.
│ │ │  0001d9a0: 4f58 05ff 7cb4 7c7a 85da bd8b 4889 2ca7  OX..|.|z....H.,.
│ │ │  0001d9b0: 901e 5f9e 3f95 1256 8a4b 56ad 32ab fb6d  .._.?..V.KV.2..m
│ │ │  0001d9c0: 7d9d 4b44 6347 deea a9d3 d98f a590 f190  }.KDcG..........
│ │ │  0001d9d0: 1acb e665 eec3 903c 45be ebd7 fb1f e1c6  ...e...<E.......
│ │ │  0001d9e0: 2faa ba4e 0e37 f4d6 aca1 a3dc e0ba 3f91  /..N.7........?.
│ │ │  0001d9f0: d45f afd5 5bc6 13b1 7e5f 76cb 3c58 0110  ._..[...~_v.<X..
│   --- /nix/store/6fnnhk953y5fjj9bbaky69xvjy2h94m2-nyan-0.3.1/lib
├── +++ /nix/store/6fnnhk953y5fjj9bbaky69xvjy2h94m2-nyan-0.3.1.check/lib
│ │   --- /nix/store/6fnnhk953y5fjj9bbaky69xvjy2h94m2-nyan-0.3.1/lib/libnyan.0.3.0.dylib
│ ├── +++ /nix/store/6fnnhk953y5fjj9bbaky69xvjy2h94m2-nyan-0.3.1.check/lib/libnyan.0.3.0.dylib
│ │ ├── arm64
│ │ │┄ Format-specific differences are supported for this file format but no file-specific differences were detected; falling back to a binary diff. file(1) reports: Mach-O 64-bit arm64 dynamically linked shared library, flags:<NOUNDEFS|DYLDLINK|TWOLEVEL|WEAK_DEFINES|BINDS_TO_WEAK|NO_REEXPORTED_DYLIBS>
│ │ │ @@ -57058,16 +57058,16 @@
│ │ │  000dee10: 0002 0400 0002 0002 0000 0078 0000 0058  ...........x...X
│ │ │  000dee20: 0000 0000 0000 00df 000d edf0 2002 000c  ............ ...
│ │ │  000dee30: 0000 0000 0000 0000 0000 0000 0000 0000  ................
│ │ │  000dee40: 0000 0000 0000 0000 0000 0000 0000 0000  ................
│ │ │  000dee50: 0000 0000 0007 c000 0000 0000 0000 0000  ................
│ │ │  000dee60: 6c69 626e 7961 6e2e 302e 332e 302e 6479  libnyan.0.3.0.dy
│ │ │  000dee70: 6c69 6200 0000 0000 0000 0000 0000 0000  lib.............
│ │ │ +000dee80: 3665 969d c3a2 49c9 db03 54f9 9ffd 7d74  6e....I...T...}t
│ │ │ +000dee90: 8740 0640 7d73 301f 442a 4bc3 1d1f 3563  .@.@}s0.D*K...5c
│ │ │ -000dee80: 968e d53e 5cca c19d 0457 e4cd f42e b356  ...>\....W.....V
│ │ │ -000dee90: 5d30 883b 0f6c 21a0 09b4 2ddb df60 cc09  ]0.;.l!...-..`..
│ │ │  000deea0: 9e2d 7dd0 a67d 6c2c 1182 1357 721e 3180  .-}..}l,...Wr.1.
│ │ │  000deeb0: 1460 a779 046b 5828 4159 9f5e 1f49 8b95  .`.y.kX(AY.^.I..
│ │ │  000deec0: 5fdf 5680 0a00 c33e 00f7 faef ca29 f988  _.V....>.....)..
│ │ │  000deed0: ff3d 7cc4 b328 a615 d5b2 4793 69d8 67bd  .=|..(....G.i.g.
│ │ │  000deee0: ce55 cdf0 66e2 d806 939e e947 8fd0 9668  .U..f......G...h
│ │ │  000deef0: 208e 8e7e 3f56 10b9 04fc 314f cb1d 98c3   ..~?V....1O....
│ │ │  000def00: 09ce f2f0 d0ec 0c46 179a 5e89 69b4 1ffc  .......F..^.i...
```
### Notify maintainers

@ethancedwards8 myself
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
GitHub: https://github.com/NixOS/nixpkgs/issues/389710
