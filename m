From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bcachefs: unlock-bcachefs-*.service fails with `device = "UUID=..."`
Date: Fri, 07 Jun 2024 04:09:48 +0000
Message-ID: <317901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317901
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When you specify the device with `UUID=...`, the `unlock-bcachefs-` service [attempts to wait on a device](https://github.com/NixOS/nixpkgs/blob/6e5c9a8064826812096631ff364eb3622fa7efa6/nixos/modules/tasks/filesystems/bcachefs.nix#L83-L85) called `UUID=...`. This doesn't work, because systemd does not translate this into a device path; it just expects a literal file named `UUID=...`. This has been fixed *specifically* for the `What=` directive in mount units, but this fix does not apply to device unit names.

The result is that you end up waiting on a device that will never exist to run a service that you might not even need if you're not using encryption (which is normally fine because of the `ExecCondition`).

We've really gotta rethink everything about how we're mounting bcachefs file systems, especially given the problems with multi-device ones.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/317901
