From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mounting /run/etc-metadata fails with overlay based `/etc`
Date: Sun, 08 Sep 2024 12:49:35 +0000
Message-ID: <340511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340511
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When building my system config with the systemd based initrd and overlay based `/etc`, the mount of /run/etc-metadata fails with `/dev/loop0 already mounted or mount point busy`.
(after adding losetup to the initrd) I can manually mount it
```sh
losetup -Pf /nix/store/[...].etc-metadata.erofs
mount /dev/loop0 /run/etc-metadata
```
and continue booting.

The have `/` set to tmpfs partition, but otherwise nothing too special.
Will hopefully create a minimal example config to reproduce this when I find the time. Just putting this out here in case somebody has a similar problem.

### Notify maintainers

I know there is probably not much you can do until I put a minimal config out there, still do you have any ideas @nikstur?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/340511
