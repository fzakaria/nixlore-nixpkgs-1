From: "zackw" <zackw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/systemd-boot: should have option to not write a random seed to the ESP
Date: Sun, 30 Mar 2025 22:00:55 +0000
Message-ID: <394739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394739
X-GitHub-Login: zackw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

If systemd-boot is selected as the bootloader, nixos-install unconditionally writes a persistent seed file for the kernel's cryptographic PRNG to the ESP (using `bootctl random-seed` or equivalent; see https://systemd.io/RANDOM_SEEDS for background on this feature).

This persistent seed file is unencrypted secret information.  In many common installation scenarios -- such as a regular old laptop -- it is unsafe to store unencrypted secret information on the ESP, which is the one partition that _cannot_ be encrypted.  Additionally, the ESP has to be a (V)FAT file system, which has no access control; in order to prevent access to the persistent seed file from the running OS, it is necessary to make _all of `/boot`_ readable only by `root`.  In particular, this means the file containing the running kernel must also be inaccessible to unprivileged users, which interferes with use of `perf` and several other troubleshooting tools.

The value of a random seed in the ESP is marginal on most current-generation hardware (anything that includes _some_ kind of hardware RNG, even if it's not fully trusted).

Therefore, I request that you add an option controlling whether nixos-install (in systemd-boot mode) writes a persistent seed file to the ESP, and I recommend that this option should be off by default.  systemd-boot will cheerfully proceed if the file is absent, so the implementation _should_ be as simple as:

1. Don't run `bootctl random-seed` unless the option (for concreteness let's call it `boot.systemd-boot.esp-random-seed.enable`) is on.
2. If the option _is_ on, poke `[ "fmask=0177" "dmask=0077" ]` into the mount options for `/boot`.  (As polish, if it's off, poke `[ "fmask=0133" "dmask=0022" ]` instead.)
3. Clearly document the tradeoffs involved in turning this option on.
    + Positive: the system will have a fully initialized `/dev/random` earlier, possibly several seconds earlier if the system does not have a hardware RNG.
    + Negative: a secret will be written to the ESP, which is unsafe in a dual boot configuration, or if untrusted people ever have physical access to the computer; the contents of `/boot` will be readable only by `root`, interfering with use of any tool that needs to look at the kernel's machine code (e.g. `perf`).

For very similar reasons, there should also be an option to turn off generation and use of `/var/lib/systemd/random-seed`.  However, that is much less important, as it _is_ possible to encrypt all of `/var`, and it _is_ possible to block access to that file from the running system without breaking anything else; it would be fine if that option were on by default.  This option would belong in a different module but I will refrain from filing a separate bug unless you want me to do that.

### Steps to reproduce

n/a -- feature request

### Expected behaviour

There should be an option to not write a random seed to the ESP.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

(Note: this issue is strictly about the installer, so this is the output from running the requested command from a shell spawned from the installer ISO.  Also, my belief that the options I'm asking for don't currently exist is based on the contents of <https://github.com/NixOS/nixpkgs/blob/release-24.11/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix>, not on anything I did in the installer.)

- system: `"x86-64-linux"`
- host os: `Linux 6.6.85, NixOS, 24.11 (Vicuna), 24.11.716389.c5701f53044`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.24.13`
- channels(root): `"nixos-24.11.716389.c5701f53044"`
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@JulienMalka

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/394739
