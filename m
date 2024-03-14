From: "reinux" <reinux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Emergency mode needs to provide network access
Date: Thu, 14 Mar 2024 01:56:21 +0000
Message-ID: <295773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295773
X-GitHub-Login: reinux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
According to the community, emergency mode doesn't have network support, and that's normal.

This is an issue because configuring and rebuilding the system usually requires network access.

While the OS itself is immutable, hardware is not, and therefore rollback can't necessarily resolve all boot issues.

In my case, something as simple as having set up a file system mount ages ago, which then I lost, was enough to put me into emergency mode.

I was able to obtain an IP address using `ip`, but setting up a route and gateway failed. I'm not sure if the community is correct in saying there is no network access in emergency mode, or if there just isn't a trivial way to enable it. Either way, it needs to be available.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set up a mount using `fileSystems` in system .nix
2. Remove the referenced disk/mount point/etc.
3. Attempt to boot; be forced into emergency mode
4. Remove mount from .nix
5. Attempt to rebuild system; be told that `git` is missing
6. `nix shell nixpkgs#git` returns error because no network connection

This problem might also arise also if you enter an incorrect `/dev/` path in `fileSystems.<mount>.device`, though I dare not try.

Nix will then complain that it doesn't see `git`. For some reason, it loads my shell, `fish`, but not git, even though they're defined together in the same config.

It also doesn't have network access, which means it can't get `git` even with `nix shell`.

Editing `/etc/fstab` isn't an option either, and editing the store is possible but [so strongly recommended against](https://discourse.nixos.org/t/how-to-edit-file-in-nix-store/19261) that the community, justifiably, refuses to divulge how.

### Expected behavior
Either a simpler way to enable the network (wifi or ethernet -- I'm on ethernet), documentation on how, or having it by default automatically upon entering emergency mode

### Additional context
Solutions proposed by the community for my particular problem:
- Insert the old disk in the original interface
  - Not an option if the old disk is dead; mucking with hardware more than necessary is inherently risky (I lost my nvme screw somewhere in my machine in the process of addressing this problem)
- Insert any disk into the original interface
  - Not an option if no other disk is on hand with the same file system
- Don't use fstab to mount things
  - Throughout the documentation, it's recommended to use `fileSystems`, which generates fstab entries
- Not to worry because you'll only be burned by this once
  - Disks die without user error, especially if you have many of them; moving a mounted disk is not an irrevocable error in other distros
- Use rollback
  - The disk has been mounted for months, and such an old rollback no longer exists

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
rei@oden ~ [SIGINT]> nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.71, NixOS, 24.05 (Uakari), 24.05.20240108.317484b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `""`
 - nixpkgs: `/nix/store/02b2x2k6pip3wrgv0kz6zzlb469lyk1f-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/295773
