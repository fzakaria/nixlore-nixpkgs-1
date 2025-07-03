From: "ak2k" <ak2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/tests/vaultwarden-litestream: init
Date: Thu, 03 Jul 2025 00:43:28 +0000
Message-ID: <421944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421944
X-GitHub-Login: ak2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Integration test for Vaultwarden with Litestream continuous replication.
Validates cross-service file access and disaster recovery.

> **Note:** This PR depends on #500605 (litestream 0.3.13 → 0.5.10). The first 3 commits are from that PR — **only the last commit is for review here.** Once #500605 merges, this can be rebased to a single commit.

## Test coverage

- **Permission setup**: litestream user in vaultwarden group, chmod via ExecStartPre
- **Backup verification**: `sync -wait` via IPC socket for deterministic replication, then restore and verify test data
- **Disaster recovery**: stop services, delete DB, restore from backup, verify checksum match
- **Service recovery**: restart both services, confirm data persists (duplicate registration returns 400)

## Things done

- [x] Uses `runTest` module style (#386873)
- [x] Added myself to maintainer-list.nix
- [x] Test passes (NixOS VM test, aarch64-linux) — verified on nixos host
- [x] Uses litestream 0.5.x IPC socket (`sync -wait`) for deterministic sync verification
- [x] `nix build .#nixosTests.vaultwarden-litestream` — pass
- [x] `nix build .#nixosTests.litestream` — pass (no regression)

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review rev 68f8d064842d`

Results for `aarch64-linux`
```
1 package updated:
litestream (0.3.13 → 0.5.10)

1 package built:
litestream
```
NixOS VM test results
```
$ nix build .#nixosTests.vaultwarden-litestream  # pass (298s)
$ nix build .#nixosTests.litestream               # pass (no regression)
```
---

cc @dotlambda @SuperSandro2000 (vaultwarden maintainers)
cc @fbrs (litestream maintainer)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/421944
base-commit: d15b857559b088d40c44acfa76692ddf99c37785
