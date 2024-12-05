From: "presto8" <presto8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ZFS auto scrub service fails if a pool is already being scrubbed
Date: Thu, 05 Dec 2024 03:24:38 +0000
Message-ID: <361952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361952
X-GitHub-Login: presto8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Setting services.zfs.autoScrub.enable = true sets up a systemd timer and service (zfs-scrub.{timer,service}) that run a script zfs-scrub-start. However, if a pool is alreay being scrubbed, this script exits with a non-zero exit code, causing the service to report a failure.
```
Dec 02 08:41:35 glados systemd[1]: Started ZFS pools scrubbing.
Dec 02 08:41:39 glados zfs-scrub-start[226541]: cannot scrub kuss_a1: currently scrubbing; use 'zpool scrub -s' to cancel scrub
Dec 02 08:42:12 glados systemd[1]: zfs-scrub.service: Main process exited, code=exited, status=1/FAILURE
Dec 02 08:42:12 glados systemd[1]: zfs-scrub.service: Failed with result 'exit-code'.
```
## Steps To Reproduce

Steps to reproduce the behavior:

1. services.zfs.autoScrub.enable = true
2. Manually start a scrub on a pool
3. sudo systemctl start zfs-scrub.service
4. Run sudo systemctl status zfs-scrub.service and observe that service exits with an error code

## Expected behavior

The zfs-scrub.service should not fail if any pools are already being scrubbed.

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.58, NixOS, 24.05 (Uakari), 24.05.20241128.d7b0fdf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/byly93y6cwi9bsnv9qgk5igaqp21jbfq-source`

## Notify maintainers

@fpletz, @srhb

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/361952
