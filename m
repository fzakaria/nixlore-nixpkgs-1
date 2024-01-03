From: "tyalie" <tyalie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/zfs: how to specify custom import procedure
Date: Wed, 03 Jan 2024 05:27:02 +0000
Message-ID: <278418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278418
X-GitHub-Login: tyalie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When I tried to follow the "ZFS on Root for NixOS" guide I hit upon the curious problem of having two `bpool` and `rpool` pools on my computer as I'm already running a ZFSonRoot with Ubuntu and I was trying out something new on an external flash drive.

When doing so the system wouldn't boot as the `zfs import` statement would fail due to non-unique pool names. This can be fixed by either pinning the device or by using the pool ID (instead of the name).

### Steps To Reproduce
Steps to reproduce the behavior:
1. use two disks and create an rpool and/or bpool on each
2. try to automatically mount one of them using the zfs driver

### Expected behavior
I would expect to be able to specify more clearly which pool I meant using other ways than just the name or at least be able to overwrite the `poolImport` function / supply a custom set of imports.

### Notify maintainers
@Luflosi @nikstur @pacien @JulienMalka @philiptaron

---
GitHub: https://github.com/NixOS/nixpkgs/issues/278418
