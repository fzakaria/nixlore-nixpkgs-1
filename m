From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nixosTests.activation-etc-overlay-{im,}mutable on aarch64-linux
Date: Sun, 25 Feb 2024 18:11:34 +0000
Message-ID: <291398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291398
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `nixosTests.activation-etc-overlay-mutable` on `aarch64-linux`

It appears to be the same as #287261, but as of the build 16 hours ago it still happens.

### Build log

https://hydra.nixos.org/build/250797229
```console
machine # activating the configuration...
machine # [   10.183756] loop1: detected capacity change from 0 to 72
machine # [   10.184647] erofs: (device loop1): mounted with root inode @ nid 36.
machine # [   10.207432] overlayfs: upperdir is in-use as upperdir/workdir of another mount, accessing files from both mounts will result in undefined behavior.
machine # [   10.208224] overlayfs: workdir is in-use as upperdir/workdir of another mount, accessing files from both mounts will result in undefined behavior.
machine # Moving mount
machine # Mounting beneath top mount
machine # Invalid argument | move-mount.c: 546: main: mount_setattr
machine # [   10.217786] systemd[1]: etc.mount: Deactivated successfully.
machine # /nix/store/svgs5g4pblxdsmnvy0ypl14g5pmd5avp-nixos-system-machine-24.05pre-git/activate: line 106: /etc/shadow: No such file or directory
machine # [   10.475052] systemd[1]: Reloading requested from client PID 990 ('systemctl') (unit backdoor.service)...
machine # [   10.475780] systemd[1]: Reloading...
machine # [   10.621310] systemd[1]: Assertion 'close_nointr(fd) != -EBADF' failed at src/basic/fd-util.c:75, function safe_close(). Aborting.
machine # [   10.622649] systemd[1]: Caught <ABRT>, from our own process.
```
### Additional context

On `x86_64-linux` there are no messages about mount manipulation:
https://hydra.nixos.org/build/250859251/log
```console
machine # activating the configuration...
machine # [   10.189783] loop1: detected capacity change from 0 to 72
machine # [   10.191137] erofs: (device loop1): mounted with root inode @ nid 36.
machine # Moving mount
machine # Mounting beneath top mount
machine # [   10.281312] systemd[1]: Reloading requested from client PID 972 ('systemctl') (unit backdoor.service)...
machine # [   10.282739] systemd[1]: Reloading...
machine # [   10.596393] systemd[1]: Reloading finished in 312 ms.
```
### Notify maintainers

@nikstur

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/291398
