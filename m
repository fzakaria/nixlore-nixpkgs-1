From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/0] initrd/zfs: import from /dev/disk/by-uuid/
Date: Thu, 26 Oct 2023 22:38:04 +0000
Message-ID: <263662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263662
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the initrd, the zpool import script tries to find the pools in `/dev/disk/by-id`.

This won't work when the device is provided by virtio or in any other use case where the disk doesn't have a serial number.

It's already an issue for NixOS own test suite: https://github.com/NixOS/nixpkgs/blob/02b72dc74a22e31b387810c7040b935b9d685d60/nixos/tests/zfs.nix#L44

But I guess it might happen quite often to regular users of virtual machines.

The fix is simple (`boot.zfs.devNodes = "/dev/disk/by-uuid";`) but the issue is very difficult to debug and figure out.

Using `by-id` will inevitably lead to issues because devices don't always have an id (https://bugzilla.redhat.com/show_bug.cgi?id=1899748).

## Solution

I suppose using `by-uuid` or `by-path` should be as reliable as each other.

I choose `by-uuid` for this PR because that's the one that was used to fix NixOS test suite but any will do.

Fixes: https://github.com/NixOS/nixpkgs/issues/156897

@jcumming @jonringer @globin @raitobezarius @ElvishJerricco @srhb

---
GitHub: https://github.com/NixOS/nixpkgs/pull/263662
base-commit: 226636176d4f00781d4c2475b99b3dff6c58ae16
