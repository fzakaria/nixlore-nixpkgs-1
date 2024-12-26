From: "dfordivam" <dfordivam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nixos 24.11: services.zfs.autoReplication broken due to incompatible zfs-replicate
Date: Thu, 26 Dec 2024 09:13:15 +0000
Message-ID: <368276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368276
X-GitHub-Login: dfordivam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

The `zfs-replicate` being used in 24.11 (3.2.13) uses `lz4c` command, which is not available from `lz4` package (or perhaps it was removed) and hence the `services.zfs.autoReplication` fails if the remote also has 24.11.

The required fix in `zfs-replicate` is this https://github.com/alunduil/zfs-replicate/commit/b6cbdae6aa5a7ec56c74a540544f63ce834b40fa

I have confirmed that bumping the `zfs-replicate` to 4.0.0 fixes this issue.

This commit fixes the issue and should be backported to 24.11 -> https://github.com/NixOS/nixpkgs/pull/358841

## Steps To Reproduce

Steps to reproduce the behavior:

1. Enable services.zfs.autoReplication on nixos 24.11

## Expected behavior

`zfs-replication.service` should succeed

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/368276
