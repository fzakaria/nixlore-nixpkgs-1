From: "krishnans2006" <krishnans2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [sshfs] Lack of `umount.fuse.sshfs` for systemd compatibility
Date: Fri, 10 Jan 2025 23:51:55 +0000
Message-ID: <372789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372789
X-GitHub-Login: krishnans2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug
As described [here](https://unix.stackexchange.com/a/652468/470604), `systemd` looks for a `umount.fuse.sshfs` script to run when a `fuse.sshfs` mount is stopped. However, no such file exists, leading to the use of the default `umount`. When the mount is a `systemd` **user** service, `umount` fails with the below error:
```
umount: /path/to/mount: must be superuser to unmount.
```
## Steps To Reproduce

Steps to reproduce the behavior:

1. Install `sshfs`
2. Create a mount systemd user service (for example, in `home-manager`)
```
systemd.user.mounts."path-to-mount" = {
  Unit = {
    Description = "filesystem mount";
    After = [ "network-online.target" ];
    Wants = [ "network-online.target" ];
  };
  Install.WantedBy = [ "default.target" ];
  Mount = {
    What = "<user@host:path>";
    Where = "/path/to/mount";
    Type = "fuse.sshfs";
    Options = "reconnect,ServerAliveInterval=15,IdentityFile=/path/to/key";
  };
};
```
3. Start then stop the `systemd` service

## Expected behavior
The mount service stops successfully, and the mount gets unmounted.

## Screenshots
![image](https://github.com/user-attachments/assets/0e6a4ff7-61b4-443a-ae9f-4c3674386c55)

## Additional context

## Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.62, NixOS, 25.05 (Warbler), 25.05.20241119.23e89b7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source`
```
## Notify maintainers

@primeos

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/372789
