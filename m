From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: enableNg causes git warning with sudo nixos-rebuild switch as root
Date: Sun, 07 Jul 2024 01:31:20 +0000
Message-ID: <325154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325154
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

With `system.switch.enableNg = true`, running `sudo sudo nixos-rebuild switch` (note the two `sudo`'s) gives
```text
fatal: detected dubious ownership in repository at '/keep/home/ikue/.config/home-manager/.git'
To add an exception for this directory, call:

	git config --global --add safe.directory /keep/home/ikue/.config/home-manager/.git
fatal: Could not read from remote repository.

Please make sure you have the correct access rights
and the repository exists.
warning: could not read HEAD ref from repo at '/keep/home/ikue/.config/home-manager', using 'master'
building the system configuration...
fatal: detected dubious ownership in repository at '/keep/home/ikue/.config/home-manager/.git'
To add an exception for this directory, call:

	git config --global --add safe.directory /keep/home/ikue/.config/home-manager/.git
fatal: Could not read from remote repository.

Please make sure you have the correct access rights
and the repository exists.
warning: could not read HEAD ref from repo at '/keep/home/ikue/.config/home-manager', using 'master'
activating the configuration...
setting up /etc...
reloading user units for ikue...
restarting sysinit-reactivation.target
```
Note that the system is still successfully updated from the master branch of my personal configuration.

Running `sudo nixos-rebuild switch` (only one sudo) gives
```text
building the system configuration...
activating the configuration...
setting up /etc...
reloading user units for ikue...
restarting sysinit-reactivation.target
```
as expected. Equivalently, the warnings occur if one is root (`sudo su`) and runs `sudo nixos-rebuild switch` and does not occur if `nixos-rebuild switch` is ran as root. I'm not sure why there is a difference between `sudo sudo` and `sudo`.

### Steps To Reproduce

The quirks in my setup that could be contributing are

- My [NixOS configuration](https://github.com/stephen-huan/nixos-config) is based on flakes. This is why a git repo is read from at all.
- I use [impermanence](https://github.com/nix-community/impermanence), which is why my configuration is in `/keep`. This means my configuration is technically on a different filesystem than `/` (which is a tmpfs). That is, `df -h` shows
```text
Filesystem             Size  Used Avail Use% Mounted on
devtmpfs               1.6G     0  1.6G   0% /dev
tmpfs                   16G   35M   16G   1% /dev/shm
tmpfs                  7.7G  6.2M  7.7G   1% /run
tmpfs                   16G  960K   16G   1% /run/wrappers
tmpfs                  2.0G  5.2M  2.0G   1% /
/dev/VolumeGroup/root  883G  283G  556G  34% /keep
efivarfs               128K   21K  103K  18% /sys/firmware/efi/efivars
tmpfs                  3.1G   52K  3.1G   1% /run/user/1000
/dev/nvme0n1p1        1022M   47M  976M   5% /boot
```
- The exact sequence of resolved symlinks is something like
```text
/etc/nixos/flake.nix -> /etc/static/nixos/flake.nix
/etc/static/nixos/flake.nix -> /home/ikue/.config/home-manager/flake.nix
/home/ikue/.config/home-manager/ -> /nix/store/8hsazz933czilwdv5094fqb6xznlmqmg-home-manager-files/.config/home-manager
/nix/store/8hsazz933czilwdv5094fqb6xznlmqmg-home-manager-files/.config/home-manager -> /nix/store/aya860p5kg2zzfrsiqnby2sz1pyysbm5-keep-home-ikue-config-home-manager
/nix/store/aya860p5kg2zzfrsiqnby2sz1pyysbm5-keep-home-ikue-config-home-manager -> /keep/home/ikue/.config/home-manager
```
- The permissions are normal as far as I can tell. That is, `stat ~/.config/home-manager/.git` shows
```text
  File: /home/ikue/.config/home-manager/.git
  Size: 4096      	Blocks: 8          IO Block: 4096   directory
Device: 254,2	Inode: 33031164    Links: 8
Access: (0755/drwxr-xr-x)  Uid: ( 1000/    ikue)   Gid: (  100/   users)
```
### Expected behavior

Wasn't sure if this was worth reporting but the original PR says

> The goal of this change is to provide an implementation of
> switch-to-configuration that is compatible (bug-for-bug,
> feature-for-feature) with the current perl script.

and I do not get the warning with the perl script.

### Notify maintainers

@jmbaur (sorry for the noise if there's something simple I'm missing!)

### Metadata

- system: `"x86_64-linux"`
- host os: `Linux 6.6.35, NixOS, 24.11 (Vicuna), 24.11.20240622.a71e967`
- multi-user?: `no` (I am on a multi-user setup)
- sandbox: `yes`
- version: `nix-env (Nix) 2.18.2`
- nixpkgs: `not found` (my nixpkgs version is a71e967ef3694799d0c418c98332f7ff4cc5f6af).

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/325154
