From: "Bohreromir" <Bohreromir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Failing rclone remount due to non existing flag --remount
Date: Tue, 07 Jan 2025 09:22:22 +0000
Message-ID: <371735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371735
X-GitHub-Login: Bohreromir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

When mounting a rclone mount and switching config. rclone breaks, because nix is using the non existing flag "--remount"
```shell
Jan 07 10:04:58 hostname systemd[1]: Reloading /mnt/onedrive...
Jan 07 10:04:58 hostname systemd[1]: Reload failed for /mnt/onedrive.
Jan 07 10:04:58 hostname mount[16639]: Error: unknown flag: --remount
Jan 07 10:04:58 hostname mount[16638]: Error: unknown flag: --remount
```
## Steps To Reproduce

Steps to reproduce the behavior:

1. install rclone
2. create config
3. add mount to config
```nix
    fileSystems = {
      "/mnt/onedrive" = {
        device = "onedrive:";
        fsType = "rclone";
        options = [
          "nodev"
          "nofail"
          "allow_other"
          "args2env"
          "config=/etc/rclone-mnt.conf"
        ];
      };
   };
```
4. switch to new config
5. switch again

## Expected behavior

Systemconfig switches to the new one, mounts are accessible.

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.61, NixOS, 25.05 (Warbler), 25.05.20241115.5e4fbfb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/hfz1qqd0z8amlgn8qwich1dvkmldik36-source`

## Notify maintainers

@SuperSandro2000
@tomfitzhenry

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/371735
