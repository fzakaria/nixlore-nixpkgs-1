From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/filesystems: mounting file system by label when that label contains spaces fails
Date: Fri, 06 Dec 2024 19:35:34 +0000
Message-ID: <362542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362542
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Mounting file system by label when that label contains spaces fails.

- The systemd mount target fails ("A dependency job for Foo\x20Bar.mount failed. See 'journalctl -xe' for details."
- mount 'LABEL=Foo Bar' fails (can't find in /etc/fstab)
- mount 'LABEL=Foo\x20Bar' fails (same as above)
- mount 'LABEL=Foo\040Bar' fails (same as above)
- mount '/Foo Bar' fails (no output, does not mount the fs)

(Same results if the mountpoint does not have a space in it.)

It looks like this is supposed to work (e.g. see https://wiki.archlinux.org/title/Fstab#Filepath_spaces) and at least the entry in fstab seems to match the Arch wiki article.

> /dev/disk/by-label/Foo\040Bar /Foo\040Bar btrfs nofail 0 0

Journal log:

> Dec 06 19:52:25 spike systemd[1]: dev-disk-by\x2dlabel-Foo\x20Bar.device: Job dev-disk-by\x2dlabel-Foo\x20Bar.device/start timed out.
> Dec 06 19:52:25 spike systemd[1]: Timed out waiting for device /dev/disk/by-label/Foo Bar.
> Dec 06 19:52:25 spike systemd[1]: Dependency failed for /Foo Bar.
> Dec 06 19:52:25 spike systemd[1]: Dependency failed for Local File Systems.
> Dec 06 19:52:25 spike systemd[1]: Dependency failed for Swapspace, a dynamic swap space manager.
> Dec 06 19:52:25 spike systemd[1]: swapspace.service: Job swapspace.service/start failed with result 'dependency'.
> Dec 06 19:52:25 spike systemd[1]: local-fs.target: Job local-fs.target/start failed with result 'dependency'.
> Dec 06 19:52:25 spike systemd[1]: local-fs.target: Triggering OnFailure= dependencies.
> Dec 06 19:52:25 spike systemd[1]: Foo\x20Bar.mount: Job Foo\x20Bar.mount/start failed with result 'dependency'.
> Dec 06 19:52:25 spike systemd[1]: dev-disk-by\x2dlabel-Foo\x20Bar.device: Job dev-disk-by\x2dlabel-Foo\x20Bar.device/start failed with result 'timeout'.

The link '/dev/disk/by-label/Foo\x20Bar' exists.

## Steps To Reproduce

Steps to reproduce the behavior:

1. mkfs.btrfs /dev/... -L 'Foo Bar'
2. fileSystems."/Foo Bar" = { label = "Foo Bar"; fsType = "btrfs"; }

## Expected behavior

The file system is mounted

## Metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.6.63, NixOS, 24.11 (Vicuna), 24.11.20241206.c85a224`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`

## Notify maintainers

@Atemu (because of #197254 I guess)

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/362542
