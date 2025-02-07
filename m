From: "srfsh" <srfsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/luksroot: cryptsetup-askpass could optionally wait more than 10 seconds
Date: Fri, 07 Feb 2025 16:02:07 +0000
Message-ID: <380124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380124
X-GitHub-Login: srfsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Then I try to remotely unlock my luks-encrypted device, the `cryptsetup-askpass` times out due to the hardcoded 10 seconds waiting for the device to be unlocked after entering the appropriate passphrase. This isn't a critical bug, since it just exits out without interrupting the booting process, however, it prints out some a "failure" text, which is a bit scary (details on Steps to Produce).

### Steps to reproduce

1. Setup remote disk unlocking setup according to the wiki (and some additional internet-fu).
2. Setup so that your key-derivation process combined with the time that is required to unlock the disk takes more than 10 seconds.
3. SSH into the machine, try to enter the passphrase.
4. The "failure" text appears.
```
$ ssh luks-encrypted-remote # <--- logging in, has shell set to /bin/cryptsetup-askpass
Passphrase for /dev/disk/by-partlabel/main-luks:  # <--- entered the pass
Waiting 10 seconds for LUKS to request a passphrase............. - failure # <--- after 10s, the failure text
Passphrase is not requested now
````

After the appropriate time has passed, the machine actually boots up despite the warning about a failure.

### Expected behaviour

A success message, if possible. Otherwise proposing to allow the user to adjust the waiting time.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

The `cryptsetup-askpass` script defined in [luksroot.nix](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/luksroot.nix#L504) could optionally wait for additional seconds, but only waits for 10 seconds (hardcoded) by default. The aforementioned script in turn calls the function [`wait_target`](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/luksroot.nix#L29) to handle the waiting, which actually is able to wait for any number of given seconds, but `cryptsetup-askpass` just hardcodes it to 10.

The current `cryptsetup-askpass` indeed works alright. What I propose is that it takes an additional parameter to specify the waiting time, so that people who know that it will take more than-usual time could opt in for that.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.8-hardened1, NixOS, 25.05 (Warbler), 25.05.20250123.0aa4755`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `not found`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/380124
