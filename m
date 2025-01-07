From: "emgre" <emgre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PostgreSQL hardening option invalid when `dataDir` is set to `/var/lib/postgresql`
Date: Tue, 07 Jan 2025 04:42:40 +0000
Message-ID: <371680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371680
X-GitHub-Login: emgre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Since the new hardening options of PostgreSQL in 24.11, it is not possible to set the `dataDir` option to `/var/lib/postgresql`. The way the hardening is written, the `ProtectSystems = strict` makes the filesystem read-only, `ReadWritePaths` is not set, and `StateDirectory` is not set.

The culprit is here: https://github.com/NixOS/nixpkgs/commit/2ebffcc4c7e7b807d4e92c44f4037c4f3b4bee81#diff-1eb0d5f14641b3640a20d71e7d4e1a9b9efcca7b152f5115f4029651bcff5817R663-R665

I think [line 663](https://github.com/NixOS/nixpkgs/blob/2ebffcc4c7e7b807d4e92c44f4037c4f3b4bee81/nixos/modules/services/databases/postgresql.nix#L663) should be `(mkIf (cfg.dataDir != "/var/lib/postgresql/${cfg.package.psqlSchema}") {` instead.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Set the `dataDir` option to `/var/lib/postgresql`
```
services.postgresql = {
    enable = true;
    dataDir = "/var/lib/postgresql";
}
```
2. Build and switch to that configuration.
3. Notice how the `postgresql` service fails with `ln: failed to create symbolic link '/var/lib/postgresql/postgresql.conf': Read-only file system`

## Expected behavior

The service should run as expected even with a `dataDir` set to `/var/lib/postgresql`, while retaining the hardening of the filesystem.

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.69, NixOS, 24.11 (Vicuna), 24.11.712485.bd27be8c9381`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos-24.11-small"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

## Notify maintainers

@mweinelt @thoughtpolice @danbst

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/371680
