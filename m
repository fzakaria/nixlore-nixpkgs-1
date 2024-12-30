From: "talex5" <talex5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Suspend/resume broken on NixOS 24.11 when using KVM
Date: Mon, 30 Dec 2024 12:23:13 +0000
Message-ID: <369376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369376
X-GitHub-Login: talex5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

systemd 256 freezes user processes before suspending. Kernels before 6.12.2 have a bug that prevents this from finishing when using KVM. Since NixOS 24.11 defaults to Linux 6.6.67, this presumably affects anyone using a VM.

The effect is that the user's desktop freezes (including the mouse pointer) for about a minute before the machine suspends, and remains frozen and unusable on resume.

Upstream report: https://github.com/systemd/systemd/issues/33083

Work-around for NixOS (from https://github.com/kachick/dotfiles/issues/959#issuecomment-2533264029):

```
systemd.services.systemd-suspend.environment.SYSTEMD_SLEEP_FREEZE_USER_SESSIONS = "false";
```
Possibly this should be the default when using a buggy kernel version.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Boot NixOS 24.11 and start a VM (I use crosvm).
2. Press the power button to suspend.

## Metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.67, NixOS, 24.11 (Vicuna), 24.11.20241227.d49da4c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(tal): `""`
 - channels(guest): `""`
 - channels(root): `""`
 - nixpkgs: `/nix/store/salp9r9j3pj9cwqf06wchs16hy8g882k-source`
```

## Notify maintainers

@flokli @kloenk

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/369376
