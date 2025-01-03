From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ZFS kmod panic in initrd on `armv7l-linux` (regression)
Date: Fri, 03 Jan 2025 23:39:09 +0000
Message-ID: <370751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370751
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

The ZFS kernel module panics with a failed assertion during initrd/stage 1 on my `armv7l-linux` machine:
```nix
[    8.939553] VERIFY3(c < SPA_MAXBLOCKSIZE >> SPA_MINBLOCKSHIFT) failed (8388607 < 32768)
[    8.947608] PANIC at zio.c:388:zio_data_buf_alloc()
```
(log taken with nixpkgs at 62c435d93bf046a5396f3016472e8f7c8e2aed65)

After the panic, boot hangs with this message, where the max time keeps increasing:
```
[    **] A start job is running for Load Kernel Modules (3min 6s / 4min 30s)
```
This affects 24.11 but not 24.05. See below for details on bisecting the bug.

## Steps To Reproduce

I can reliably reproduce the issue on my hardware with my config:

- Hardware: Synology DS214 (Marvell Armada XP MV78230)
- Arch: `armv7l-linux` cross-compiled on `x86_64-linux`
- Bootloader: U-Boot (build included with device) + `boot.loader.generationsDir.enable = true`
- Initrd: `boot.initrd.systemd.enable = true`
- Root filesystem: ZFS (`boot.supportedFilesystems = [ "zfs" ]`)

## Expected behavior

System should boot and mount pools successfully. This config has worked for 2+ years.

## Additional context

The issue seems specific to either `armv7l` or cross-compilation or my hardware. I have `x86_64-linux` machines running ZFS that are not affected (at the same nixpkgs commits).

It doesn't seem to be introduced by either a ZFS or Linux kernel update.

## Bisect results

**Update:** The issue was introduced in dd80ca4d00c685ad1df5d312d1a6fc9e02265539 (https://github.com/NixOS/nixpkgs/pull/316761).

Bisection log
Good/unaffected nixpkgs/Linux/ZFS versions:

- 0b49ef697b3e5cff1e6f18033de2b422e2fe1f43 (24.05 stable / May 22 '24 / Linux 6.8.10 / ZFS 2.2.4)
- d063c1dd113c91ab27959ba540c0d9753409edf3 (24.05 stable / Nov 4 '24 / Linux 6.6.59 / ZFS 2.2.6)
- e8c38b73aeb218e27163376a2d617e61a2ad9b59 (24.05 stable / Nov 16 '24 / Linux 6.6.61 / ZFS 2.2.6)
- c72bae2be7222fad0a6f92e3ea766e81059f63f0 (24.11 unstable, staging / Jun 7 '24 / Linux 6.6.32 / ZFS 2.2.4)
- 6acfb07b7ff392f1cdfe2dfb96f21cb919ca359d (24.11 unstable / Jun 24 '24 / Linux 6.6.35 / ZFS 2.2.4)
- d06d11ac353c611e365d6b88b23631620b75358c (24.11 unstable / Jun 24 '24 / Linux 6.6.35 / ZFS 2.2.4)
- 8149b10d55a1cd73e4d8f164ecef320469817a34 (24.11 unstable / Jul 3 '24 / Linux 6.6.36 / ZFS 2.2.4)
- 5041afcd2b075aad48f4336668b129cd318edc8b (24.11 unstable / Jul 6 '24 / Linux 6.6.37 / ZFS 2.2.4)

Bad/affected nixpkgs/Linux/ZFS versions:

- edf04b75c13c2ac0e54df5ec5c543e300f76f1c9 (24.11 stable / Dec 31 '24 / Linux 6.6.68 / ZFS 2.2.7)
- 62c435d93bf046a5396f3016472e8f7c8e2aed65 (24.11 stable / Nov 30 '24 / Linux 6.6.63 / ZFS 2.2.6)
- 586d22803fcd15e6c3ee916bcbac585409fa6640 (24.11 unstable / Sep 28 '24 / Linux 6.6.52 / ZFS 2.2.6)
- 3301b1004476f5ce55ba3211624ac64e4a37fea9 (24.11 unstable / Jul 27 '24 / Linux 6.6.42 / ZFS 2.2.4)
- 7a95a8948b9ae171337bbf2794459dbe167032ed (24.11 unstable / Jul 8 '24 / Linux 6.6.37 / ZFS 2.2.4)
- 3f2ede54b4fc8414f0ea4fbcb7d1999aadd90ccf (24.11 unstable / Jul 4 '24 / Linux 6.6.36 / ZFS 2.2.4)
- 1766c845a88dd9d4f303b8c1f639e9f2ac2aa4a2 (24.11 unstable, staging / Jun 24 '24 / Linux 6.6.65 / ZFS 2.2.4)
- 857d0ab18b94ab670e94414e91d0156da6cdf327 (24.11 unstable, staging / Jun 15 '24 / Linux 6.6.33 / ZFS 2.2.4)
- 4f7faf6b88aaf27b7f75079fb70cdb60d86cfe01 (24.11 unstable, staging / Jun 7 '24 / Linux 6.6.32 / ZFS 2.2.4)
- c6c3dd72cbedbc43ea79adfb17eeb1402d4ad268 (24.11 unstable, Jun 6 '24 / Linux 6.6.32 / ZFS 2.2.4)

Rebuilds can take a long time, so my progress is slow. There are also some commits in the staging branch that don't build.

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/370751
