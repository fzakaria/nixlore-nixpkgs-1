From: "sefidel" <sefidel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ZFS zedlets are run without required binaries
Date: Mon, 23 Dec 2024 17:56:47 +0000
Message-ID: <367716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367716
X-GitHub-Login: sefidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Zedlets seems to be run with a hard-coded path of `/usr/bin:/bin:/usr/sbin:/sbin`, and NixOS does not have any binaries there by default. Since tasks like sending a push notification requires external binaries like `curl`, they all fail.

## Steps To Reproduce

Steps to reproduce the behavior:

1. set `services.zfs.zed.settings.ZED_NTFY_TOPIC` to a random value
2. `*-notify.sh` zedlets fail with `exit=1`
3. error seems to occur on a call to `zed_check_cmd` (both `sed` and `curl` is not found, code=2)

## Expected behavior

I expect various notify tasks that requires external binaries like `curl` to succeed.

## Screenshots

## Additional context

- [Required binaries are provided to the service](https://github.com/NixOS/nixpkgs/blob/d70bd19e0a38ad4790d3913bf08fcbfc9eeca507/nixos/modules/tasks/filesystems/zfs.nix#L707-L716), but [zed is not using the provided PATH to run zedlets](https://github.com/openzfs/zfs/blob/1acd2469643f8543f2941cdc72f977d56521c4c9/cmd/zed/zed_event.c#L801)
- I was able to do a hacky workaround by supplying the path manually with the [discouraged `-P` flag](https://openzfs.github.io/openzfs-docs/man/master/8/zed.8.html#P).

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.66, NixOS, 25.05 (Warbler), 25.05.20241219.d70bd19`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.25.3`
 - nixpkgs: `/etc/nixpkgs/channels/nixpkgs`

## Notify maintainers

@amarshall

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/367716
