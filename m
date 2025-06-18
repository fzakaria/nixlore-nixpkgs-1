From: "mufeedali" <mufeedali@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pam: Ability to enable systemd_loadkey
Date: Wed, 18 Jun 2025 21:28:23 +0000
Message-ID: <417965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417965
X-GitHub-Login: mufeedali
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Currently, NixOS doesn't have a way to easily make use of the systemd_loadkey.so module built into systemd. This module serves the same purpose as pam_gdm.so does in GDM.

It basically allows unlocking the secret service keyring (GNOME Keyring or KWallet) on boot with autologin enabled as long as you have typed a password to unlock a LUKS partition for boot. This makes it possible to securely and frictionlessly boot with a single passsword entry at the very beginning of the boot process.

SDDM example: https://github.com/sddm/sddm/issues/930#issuecomment-2283124126
FreeDesktop link: https://www.freedesktop.org/software/systemd/man/256/pam_systemd_loadkey.html


### Steps to reproduce

1. Try to enable systemd_loadkey.so
2. Find out there's no clean "nix" way of doing it.

### Expected behaviour

Something similar to "enableGnomeKeyring" that just enables it.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

Shouldn't matter but:

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.2, NixOS, 25.11 (Xantusia), 25.11.20250617.9e83b64`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos"`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/417965
