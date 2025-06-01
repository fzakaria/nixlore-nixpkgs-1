From: "tedsteen" <tedsteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zfs: degraded pool is actually imported but will still do 60 retries
Date: Sun, 01 Jun 2025 22:28:21 +0000
Message-ID: <413060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413060
X-GitHub-Login: tedsteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When a pool is in a degraded state boot will take a long time since [this line](https://github.com/NixOS/nixpkgs/blob/f9969bf7f6a6ab7e0fadd889ddd9fa6ad8cc5288/nixos/modules/tasks/filesystems/zfs.nix#L104) only checks for `"ONLINE"`.
The state will remain degraded until the retry mechanism gives up and the pool will [still be imported](https://github.com/NixOS/nixpkgs/blob/f9969bf7f6a6ab7e0fadd889ddd9fa6ad8cc5288/nixos/modules/tasks/filesystems/zfs.nix#L213).

tldr; A `DEGRADED` zpool is actually imported but the retry mechanism still retries 60 times causing a long delay during boot.

### Steps to reproduce

1. Create a pool with raidz1
2. Corrupt one disk (`sudo dd if=/dev/zero of=/dev/disk/by-id/<my-disk> bs=1M count=100`)
3. Restart and wait...

### Expected behaviour

When reaching a degraded state continue

### Screenshots

_No response_

### Relevant log output
```console
Jun 01 22:58:23 test1 systemd[1]: Starting Import ZFS pool "mediapool"...
Jun 01 22:58:23 test1 zfs-import-mediapool-start[542]: importing ZFS pool "mediapool"...Pool mediapool in state MISSING, waiting
Jun 01 22:58:24 test1 zfs-import-mediapool-start[542]: Pool mediapool in state MISSING, waiting
Jun 01 22:58:27 test1 zfs-import-mediapool-start[542]: Pool mediapool in state DEGRADED, waiting
Jun 01 22:58:30 test1 zfs-import-mediapool-start[542]: Pool mediapool in state DEGRADED, waiting
... # goes on until 60 retries are done
```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.12.30, NixOS, 25.11 (Xantusia), 25.11.20250527.4faa5f5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/7z0c39jdpwfp86vbibi8q2l0pa22y77s-source`

### Notify maintainers

@adamcstephens @amarshall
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
GitHub: https://github.com/NixOS/nixpkgs/issues/413060
