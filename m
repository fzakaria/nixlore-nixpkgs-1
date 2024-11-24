From: "ismell" <ismell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/nixos-containers: Support delegating zfs datasets
Date: Sun, 24 Nov 2024 05:21:08 +0000
Message-ID: <358625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358625
X-GitHub-Login: ismell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

ZFS has a `zone` command and `zoned` property: https://openzfs.github.io/openzfs-docs/man/master/8/zfs-zone.8.html

This is useful to delegate the filesystem into the container so that it can be managed from within the container. It would be great if a `zfs.datasets = [ "zones/XXX/data" ];` type parameter could be added to the container config. This would take care of moving the dataset into the container. The `/dev/zfs` node needs to be accessible from inside the container. The `zfs` service also needs to run inside the container so the filesystems can be mounted.

## Notify maintainers

@kira-bruneau

---
GitHub: https://github.com/NixOS/nixpkgs/issues/358625
