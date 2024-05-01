From: "Andy3153" <Andy3153@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `su` does not work in`nixos-enter`: Authentication service cannot retrieve authentication info
Date: Wed, 01 May 2024 13:50:29 +0000
Message-ID: <308285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308285
X-GitHub-Login: Andy3153
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`su` does not work while chrooting into any NixOS installation, even if it has only the bare minimum installed, it's clean, it's brand new etc.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nixos-enter`
2. `su`

### Expected behavior
I can run the `su` command normally. Any other distro that I've chrooted into I was able to switch to another user.

### Screenshots
```console
[nixos@nixos:~]$ sudo nixos-enter
setting up /etc...
bash: warning: setlocale: LC_NUMERIC: cannot change locale (ro_RO.UTF-8): No such file or directory
bash: warning: setlocale: LC_TIME: cannot change locale (ro_RO.UTF-8): No such file or directory

[root@nixos:/]# su
su: command not found

[root@nixos:/]# export PATH=/nix/var/nix/profiles/system/sw/sbin/:/nix/var/nix/profiles/system/sw/bin/:$PATH

[root@nixos:/]# su
su: Authentication service cannot retrieve authentication info
(Ignored)
Cannot execute /run/current-system/sw/bin/bash: No such file or directory

[root@nixos:/]#
```

### Additional context
By the way, ignore I need to manually set `$PATH`, that’s another issue I found, but at least I worked around it. 

Also, I want to do this because I want to run some commands post-installation to clone some Git repos in my `$HOME` and I also want to enable Home Manager for my user (I use the standalone installation). Basically my use case is use `su` to switch users to someone that isn't root.

I've posted this on other sites before: [1](https://www.reddit.com/r/NixOS/comments/1ch1gh9/su_does_not_work_innixosenter_authentication/) [2](https://discourse.nixos.org/t/su-does-not-work-in-nixos-enter-authentication-service-cannot-retrieve-authentication-info/43258)

### Notify maintainers
`nixos-enter` doesn't appear on search.nixos.org. Taking maintainer from manpage: @edolstra

`coreutils` for `chroot`: @dasJ 

`su` doesn't seem to have any maintainers.

### Metadata
Basically what you'd get on the latest 23.11 image, because that's where I'm running this. I want to run it post-install, before first boot.


Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[nixos@nixos:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.73, NixOS, 23.11 (Tapir), 23.11.3019.8bf65f17d807`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11.3019.8bf65f17d807"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/308285
