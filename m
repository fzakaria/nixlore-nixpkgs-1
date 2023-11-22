From: "kylehendricks" <kylehendricks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SnapRAID package doesn't support split parity files
Date: Wed, 22 Nov 2023 17:54:59 +0000
Message-ID: <269248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269248
X-GitHub-Login: kylehendricks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When specifying multiple paths in a single parityFile entry (SnapRAID [split-parity feature](https://www.snapraid.it/manual#7.1)), the `snapraid-sync.service` systemd service failes with the following error:
```Failed to set up mount namespacing: /run/systemd/unit-root/mnt/parity1/snapraid1.parity,/mnt/parity1/snapraid2.parity: No such file or directory```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create a SnapRAID config and specify a `snapraid.parityFiles` entry like so:  `"/mnt/parity1/snapraid1.parity,/mnt/parity1/snapraid2.parity"`
2. Manually run the snapraid sync: ```sudo systemctl start snapraid-sync.service```
3. Observe the error: `sudo journalctl -u snapraid-sync.service`

### Expected behavior
The `snapraid-sync.service` runs without error.

### Additional context
SnapRAID has a [feature](https://www.snapraid.it/manual#7.1) where you can specify "split" parity files.  This is useful when you're using 16tb or bigger ext4-formatted disks for parity.  ext4 doesn't support files bigger than 16tb so this "split parity file" can be used to specify two parity files on a single raid disk and SnapRAID will automatically use the second file when the first cannot grow anymore (hits 16TB).  You specify these multiple files by putting multiple comma-separated paths in the [parity" option](https://www.snapraid.it/manual#7.1).  This mostly already works except when it comes to the scheduled systemd sync job where it specifies [`ReadWritePaths`](https://github.com/NixOS/nixpkgs/blob/bef55841a27cd41710bf52e6d6de41bd8733a1fc/nixos/modules/tasks/snapraid.nix#L215-L223).  If you specify a parity with multiple files you'll get an error when the systemd job runs:
```Failed to set up mount namespacing: /run/systemd/unit-root/mnt/parity1/snapraid1.parity,/mnt/parity1/snapraid2.parity: No such file or directory```
It seems like since SnapRAID essentially does not allow commas in the parity file paths it would be OK to split on comma here?

### Notify maintainers
@makefu @r-ryantm 


### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.62, NixOS, 23.05 (Stoat), 23.05.20231121.767986a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.6`
 - channels(root): `"nixos"`
 - channels(khendricks): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

### Priorities

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/269248
