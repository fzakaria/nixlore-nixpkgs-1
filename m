From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unreproducible Package: libvlc (plugins.dat)
Date: Thu, 27 Mar 2025 09:14:12 +0000
Message-ID: <393651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393651
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs Revision

fedcba

### Introduction

Building **libvlc** multiple times does not yield bit-by-bit identical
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
nix-build '<nixpkgs>' -A libvlc && nix-build '<nixpkgs>' -A libvlc --check --keep-failed
```
Or using the new command line style:
```
nix build nixpkgs#libvlc && nix build nixpkgs#libvlc --rebuild --keep-failed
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
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A libvlc)
```
Or with the new command line style:
```
nix log $(nix path-info --derivation nixpkgs#libvlc)
```
### Diffoscope log
```console
/nix/store/1wdizlm709ncfjdipq0pwmlffvmw8g32-libvlc-3.0.21/lib/vlc/plugins/plugins.dat vs.
/nix/store/1wdizlm709ncfjdipq0pwmlffvmw8g32-libvlc-3.0.21.check/lib/vlc/plugins/plugins.dat ¶
Offset 1, 16714 lines modified	Offset 1, 16714 lines modified
Diff chunk too large, falling back to line-by-line diff (1534 lines added, 1534 lines removed)
00000000:·6361·6368·6520·766c·6320·332e·302e·3231··cache·vlc·3.0.21	00000000:·6361·6368·6520·766c·6320·332e·302e·3231··cache·vlc·3.0.21
00000010:·2200·0000·1400·0000·0100·0000·0800·4d50··".............MP	00000010:·2200·0000·1400·0000·0100·0000·0b00·5075··".............Pu
00000020:·4547·2d54·5300·1500·5453·206d·7578·6572··EG-TS...TS·muxer	00000020:·6c73·6541·7564·696f·0018·0050·756c·7365··lseAudio...Pulse
00000030:·2028·6c69·6264·7662·7073·6929·0000·0002···(libdvbpsi)....	00000030:·6175·6469·6f20·6175·6469·6f20·6f75·7470··audio·audio·outp
00000040:·0000·0007·006d·7578·5f74·7300·0300·7473··.....mux_ts...ts	00000040:·7574·0000·0003·0000·0006·0070·756c·7365··ut.........pulse
00000050:·0005·004f·7065·6e00·0600·436c·6f73·6500··...Open...Close.	00000050:·000b·0070·756c·7365·6175·6469·6f00·0300··...pulseaudio...
00000060:·0900·736f·7574·206d·7578·0078·0000·001a··..sout·mux.x....	00000060:·7061·0005·004f·7065·6e00·0600·436c·6f73··pa...Open...Clos
00000070:·0006·0000·0000·0000·0000·0000·0000·0000··................	00000070:·6500·0d00·6175·6469·6f20·6f75·7470·7574··e...audio·output
00000080:·0000·0500·0000·0000·0000·0000·0000·0000··................	00000080:·00a0·0000·0002·0006·0000·0000·0000·0000··................
00000090:·0000·0000·0000·0000·0000·0000·0700·0000··................	00000090:·0000·0000·0000·0000·0200·0000·0000·0000··................
000000a0:·0000·0000·0000·0000·0000·0000·00f7·0100··................	000000a0:·0000·0000·0000·0000·0000·0000·0000·0000··................
000000b0:·0000·0000·0000·0000·0000·0000·0000·0000··................

(...etc)
```
### Notify maintainers

@alois31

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
GitHub: https://github.com/NixOS/nixpkgs/issues/393651
