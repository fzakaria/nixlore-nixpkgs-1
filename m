From: "usertam" <usertam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unreproducible Package: e2fsprogs (on darwin)
Date: Sat, 17 May 2025 06:48:58 +0000
Message-ID: <407824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407824
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs Revision

41da83c551d7cb4a6fa26a8b8669d746f1d17d8a

### Introduction

Building `e2fsprogs` locally on `aarch64-darwin` and `x86_64-darwin` produces output that differs from the official cache. I tested this on two macOS machines, they agreed on `56930 350` rather than `351   350` from the cache. No idea why.
```
$ nix build nixpkgs/master#legacyPackages.aarch64-darwin.e2fsprogs --rebuild --keep-failed
error: derivation '/nix/store/m1g29312p8mqijb7xdm3h5fxm96widlg-e2fsprogs-1.47.2.drv' may not be deterministic: output '/nix/store/8c2970wsy6mfnqpbkf6pab083vybk7mq-e2fsprogs-1.47.2' differs from '/nix/store/8c2970wsy6mfnqpbkf6pab083vybk7mq-e2fsprogs-1.47.2.check'
```
### Steps to reproduce

### 1. Build the package

This step will build the package. Specific arguments are passed to the command
to keep the build artifacts so we can compare them in case of differences.

Execute the following command:
```
nix-build '<nixpkgs>' -A e2fsprogs && nix-build '<nixpkgs>' -A e2fsprogs --check --keep-failed
```
Or using the new command line style:
```
nix build nixpkgs#e2fsprogs && nix build nixpkgs#e2fsprogs --rebuild --keep-failed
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
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A e2fsprogs)
```
Or with the new command line style:
```
nix log $(nix path-info --derivation nixpkgs#e2fsprogs)
```
### Diffoscope log
```console
$ nix run nixpkgs#diffoscopeMinimal -- --exclude-directory-metadata recursive /nix/store/8c2970wsy6mfnqpbkf6pab083vybk7mq-e2fsprogs-1.47.2 /nix/store/8c2970wsy6mfnqpbkf6pab083vybk7mq-e2fsprogs-1.47.2.check

--- /nix/store/8c2970wsy6mfnqpbkf6pab083vybk7mq-e2fsprogs-1.47.2
+++ /nix/store/8c2970wsy6mfnqpbkf6pab083vybk7mq-e2fsprogs-1.47.2.check
│   --- /nix/store/8c2970wsy6mfnqpbkf6pab083vybk7mq-e2fsprogs-1.47.2/lib
├── +++ /nix/store/8c2970wsy6mfnqpbkf6pab083vybk7mq-e2fsprogs-1.47.2.check/lib
│ │   --- /nix/store/8c2970wsy6mfnqpbkf6pab083vybk7mq-e2fsprogs-1.47.2/lib/libblkid.a
│ ├── +++ /nix/store/8c2970wsy6mfnqpbkf6pab083vybk7mq-e2fsprogs-1.47.2.check/lib/libblkid.a
│ │┄ Format-specific differences are supported for ar(1) archives but no file-specific differences were detected; falling back to a binary diff. file(1) reports: current ar archive random library
│ │ @@ -1,10 +1,10 @@
│ │  00000000: 213c 6172 6368 3e0a 2331 2f32 3020 2020  !<arch>.#1/20
│ │  00000010: 2020 2020 2020 2020 3020 2020 2020 2020          0
│ │ +00000020: 2020 2020 3536 3933 3020 3335 3020 2020      56930 350
│ │ -00000020: 2020 2020 3335 3120 2020 3335 3020 2020      351   350
│ │  00000030: 3130 3036 3434 2020 3130 3336 2020 2020  100644  1036
│ │  00000040: 2020 600a 5f5f 2e53 594d 4445 4620 534f    `.__.SYMDEF SO
│ │  00000050: 5254 4544 0000 0000 2801 0000 0101 0000  RTED....(.......
│ │  00000060: 0832 0000 0000 0000 5004 0000 4400 0000  .2......P...D...
│ │  00000070: 200d 0000 d801 0000 30e6 0000 5700 0000   .......0...W...
│ │  00000080: 200d 0000 7000 0000 200d 0000 8700 0000   ...p... .......
│ │  00000090: 200d 0000 9700 0000 200d 0000 1201 0000   ....... .......
│ │   --- /nix/store/8c2970wsy6mfnqpbkf6pab083vybk7mq-e2fsprogs-1.47.2/lib/libcom_err.a
│ ├── +++ /nix/store/8c2970wsy6mfnqpbkf6pab083vybk7mq-e2fsprogs-1.47.2.check/lib/libcom_err.a
│ │┄ Format-specific differences are supported for ar(1) archives but no file-specific differences were detected; falling back to a binary diff. file(1) reports: current ar archive random library
│ │ @@ -1,10 +1,10 @@
│ │  00000000: 213c 6172 6368 3e0a 2331 2f32 3020 2020  !<arch>.#1/20
│ │  00000010: 2020 2020 2020 2020 3020 2020 2020 2020          0
│ │ +00000020: 2020 2020 3536 3933 3020 3335 3020 2020      56930 350
│ │ -00000020: 2020 2020 3335 3120 2020 3335 3020 2020      351   350
│ │  00000030: 3130 3036 3434 2020 3531 3620 2020 2020  100644  516
│ │  00000040: 2020 600a 5f5f 2e53 594d 4445 4620 534f    `.__.SYMDEF SO
│ │  00000050: 5254 4544 0000 0000 a000 0000 0000 0000  RTED............
│ │  00000060: 4802 0000 1200 0000 4802 0000 1c00 0000  H.......H.......
│ │  00000070: 4802 0000 2d00 0000 4802 0000 bb00 0000  H...-...H.......
│ │  00000080: 481f 0000 c400 0000 481f 0000 d200 0000  H.......H.......
│ │  00000090: 481f 0000 0401 0000 e828 0000 0f01 0000  H........(......
│ │   --- /nix/store/8c2970wsy6mfnqpbkf6pab083vybk7mq-e2fsprogs-1.47.2/lib/libe2p.a
│ ├── +++ /nix/store/8c2970wsy6mfnqpbkf6pab083vybk7mq-e2fsprogs-1.47.2.check/lib/libe2p.a
│ │┄ Format-specific differences are supported for ar(1) archives but no file-specific differences were detected; falling back to a binary diff. file(1) reports: current ar archive random library
│ │ @@ -1,10 +1,10 @@
│ │  00000000: 213c 6172 6368 3e0a 2331 2f32 3020 2020  !<arch>.#1/20
│ │  00000010: 2020 2020 2020 2020 3020 2020 2020 2020          0
│ │ +00000020: 2020 2020 3536 3933 3020 3335 3020 2020      56930 350
│ │ -00000020: 2020 2020 3335 3120 2020 3335 3020 2020      351   350
│ │  00000030: 3130 3036 3434 2020 3131 3234 2020 2020  100644  1124
│ │  00000040: 2020 600a 5f5f 2e53 594d 4445 4620 534f    `.__.SYMDEF SO
│ │  00000050: 5254 4544 0000 0000 6001 0000 0000 0000  RTED....`.......
│ │  00000060: a804 0000 1200 0000 a804 0000 3f01 0000  ............?...
│ │  00000070: 0897 0000 3c02 0000 98dc 0000 7e02 0000  ....<.......~...
│ │  00000080: a8eb 0000 d202 0000 58f3 0000 2500 0000  ........X...%...
│ │  00000090: a804 0000 3900 0000 a804 0000 9002 0000  ....9...........
│ │   --- /nix/store/8c2970wsy6mfnqpbkf6pab083vybk7mq-e2fsprogs-1.47.2/lib/libext2fs.a
│ ├── +++ /nix/store/8c2970wsy6mfnqpbkf6pab083vybk7mq-e2fsprogs-1.47.2.check/lib/libext2fs.a
│ │┄ Format-specific differences are supported for ar(1) archives but no file-specific differences were detected; falling back to a binary diff. file(1) reports: current ar archive random library
│ │ @@ -1,10 +1,10 @@
│ │  00000000: 213c 6172 6368 3e0a 2331 2f32 3020 2020  !<arch>.#1/20
│ │  00000010: 2020 2020 2020 2020 3020 2020 2020 2020          0
│ │ +00000020: 2020 2020 3536 3933 3020 3335 3020 2020      56930 350
│ │ -00000020: 2020 2020 3335 3120 2020 3335 3020 2020      351   350
│ │  00000030: 3130 3036 3434 2020 3231 3738 3820 2020  100644  21788
│ │  00000040: 2020 600a 5f5f 2e53 594d 4445 4620 534f    `.__.SYMDEF SO
│ │  00000050: 5254 4544 0000 0000 b814 0000 0000 0000  RTED............
│ │  00000060: 6055 0000 1400 0000 6055 0000 2b00 0000  `U......`U..+...
│ │  00000070: 6055 0000 4000 0000 6055 0000 5800 0000  `U..@...`U..X...
│ │  00000080: 6055 0000 7600 0000 6055 0000 9200 0000  `U..v...`U......
│ │  00000090: 6055 0000 6102 0000 88c5 0000 4a14 0000  `U..a.......J...
│ │   --- /nix/store/8c2970wsy6mfnqpbkf6pab083vybk7mq-e2fsprogs-1.47.2/lib/libss.a
│ ├── +++ /nix/store/8c2970wsy6mfnqpbkf6pab083vybk7mq-e2fsprogs-1.47.2.check/lib/libss.a
│ │┄ Format-specific differences are supported for ar(1) archives but no file-specific differences were detected; falling back to a binary diff. file(1) reports: current ar archive random library
│ │ @@ -1,10 +1,10 @@
│ │  00000000: 213c 6172 6368 3e0a 2331 2f32 3020 2020  !<arch>.#1/20
│ │  00000010: 2020 2020 2020 2020 3020 2020 2020 2020          0
│ │ +00000020: 2020 2020 3536 3933 3020 3335 3020 2020      56930 350
│ │ -00000020: 2020 2020 3335 3120 2020 3335 3020 2020      351   350
│ │  00000030: 3130 3036 3434 2020 3838 3420 2020 2020  100644  884
│ │  00000040: 2020 600a 5f5f 2e53 594d 4445 4620 534f    `.__.SYMDEF SO
│ │  00000050: 5254 4544 0000 0000 1001 0000 1902 0000  RTED............
│ │  00000060: 3875 0000 2902 0000 3875 0000 0000 0000  8u..)...8u......
│ │  00000070: b803 0000 1300 0000 b803 0000 2e00 0000  ................
│ │  00000080: b803 0000 db00 0000 c035 0000 8800 0000  .........5......
│ │  00000090: c820 0000 5b01 0000 5057 0000 5c00 0000  . ..[...PW..\...
│ │   --- /nix/store/8c2970wsy6mfnqpbkf6pab083vybk7mq-e2fsprogs-1.47.2/lib/libuuid.a
│ ├── +++ /nix/store/8c2970wsy6mfnqpbkf6pab083vybk7mq-e2fsprogs-1.47.2.check/lib/libuuid.a
│ │┄ Format-specific differences are supported for ar(1) archives but no file-specific differences were detected; falling back to a binary diff. file(1) reports: current ar archive random library
│ │ @@ -1,10 +1,10 @@
│ │  00000000: 213c 6172 6368 3e0a 2331 2f32 3020 2020  !<arch>.#1/20
│ │  00000010: 2020 2020 2020 2020 3020 2020 2020 2020          0
│ │ +00000020: 2020 2020 3536 3933 3020 3335 3020 2020      56930 350
│ │ -00000020: 2020 2020 3335 3120 2020 3335 3020 2020      351   350
│ │  00000030: 3130 3036 3434 2020 3435 3220 2020 2020  100644  452
│ │  00000040: 2020 600a 5f5f 2e53 594d 4445 4620 534f    `.__.SYMDEF SO
│ │  00000050: 5254 4544 0000 0000 9000 0000 2500 0000  RTED........%...
│ │  00000060: 280b 0000 3c00 0000 280b 0000 0000 0000  (...<...(.......
│ │  00000070: 0802 0000 0c00 0000 6004 0000 1a00 0000  ........`.......
│ │  00000080: 5808 0000 5100 0000 280b 0000 6000 0000  X...Q...(...`...
│ │  00000090: 280b 0000 7600 0000 280b 0000 8a00 0000  (...v...(.......
```
### Notify maintainers

no maintainers...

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
GitHub: https://github.com/NixOS/nixpkgs/issues/407824
