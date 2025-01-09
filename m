From: "kjkent" <kjkent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ffmpeg-headless
Date: Thu, 09 Jan 2025 00:34:08 +0000
Message-ID: <372254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372254
X-GitHub-Login: kjkent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build `ffmpeg-headless-7.1` (package: `ffmpeg-headless`)

## Build log

Build Log
The full build log is 6922 lines long, here's the end:
```
error: builder for '/nix/store/3snpf9zy75zm75q7adp5c595qdybykb1-ffmpeg-headless-7.1.drv' failed with exit code 2;k -Wall -O3 -DNDEBUG  -MMD -MF test/buildtest_stack.d.tmp -MT test/bu       last 25 log lines:
       > TEST    checkasm-g722dsp
       > TEST    checkasm-h263dsp
       > TEST    checkasm-h264chroma
       > TEST    checkasm-h264dsp
       > TEST    checkasm-h264pred
       > TEST    checkasm-h264qpel
       > TEST    checkasm-hevc_add_res
       > TEST    checkasm-hevc_deblock
       > TEST    checkasm-hevc_idct
       > TEST    checkasm-hevc_pel
       > TEST    checkasm-hevc_sao
       > TEST    checkasm-huffyuvdsp
       > TEST    checkasm-idctdsp
       > TEST    checkasm-jpeg2000dsp
       > TEST    checkasm-llauddsp
       > TEST    checkasm-lls
       > TEST    checkasm-llviddsp
       > TEST    checkasm-llviddspenc
       > TEST    checkasm-lpc
       > TEST    checkasm-motion
       > TEST    checkasm-mpegvideoencdsp
       > Test checkasm-lls failed. Look at tests/data/fate/checkasm-lls.err for details.
       > TEST    checkasm-opusdsp
       > make: *** [tests/Makefile:310: fate-checkasm-lls] Error 1
       > make: *** Waiting for unfinished jobs....
       For full logs, run 'nix log /nix/store/3snpf9zy75zm75q7adp5c595qdybykb1-ffmpeg-headless-7.1.drv'.
error: 1 dependencies of derivation '/nix/store/04ybxmf402gb9gffvj1jja716m7sz5xv-pipewire-1.2.7.drv' failed to build
error: 1 dependencies of derivation '/nix/store/945w30ikh90iq8ivlvlfpp91jh2phgln-etc-alsa-conf.d-49-pipewire-modules.conf.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3zg0czgdyrb9pi6djj16qa54q8c41gkn-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rc1xn0b576wmin5f756xna8v2x00nd2b-nixos-system-klap-25.05.20250104.8f3e1f8.478c747.drv' failed to build
```
## Additional context

This build failure has started happening on two machines from a few days ago, and both when attempting to build with the `nixos-24.11` and `nixpkgs-unstable` branches.

I'm kinda confused as I just built, got the above errors, then started a git bisect to find the cause and... it now seems to be build successfully on the same commit it failed on a few mins ago. If it fails again and I find more info from the bisect I'll comment below.

## Metadata
```
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.2-zen1, NixOS, 24.11 (Vicuna), 24.11.20250103.d29ab98`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/i0h8hf708hppbk070zsksgqm2k95rxpr-source`
```
## Notify maintainers

@Atemu @jopejoe1 @emily-is-my-username

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/372254
