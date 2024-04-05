From: "Thatoo" <Thatoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VirtualBox guest make `nixos-rebuild switch` very slow at `setting up tmpfiles` step.
Date: Fri, 05 Apr 2024 11:08:30 +0000
Message-ID: <301808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301808
X-GitHub-Login: Thatoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After installing VirtualBox guest addition, `nixos-rebuild switch` is extremely slow. `setting up tmpfiles step` takes few minutes.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install VirtualBox like
```
  virtualisation.virtualbox.host.enable = true;
  users.extraGroups.vboxusers.members = [ "user" ];
  virtualisation.virtualbox.guest.enable = true;
```
3. launch a `nixos-rebuild switch` command
4. witness that `setting up tmpfiles` step takes a very long time

### Expected behavior
`nixos-rebuild switch` should be as fast as if the line
`  virtualisation.virtualbox.guest.enable = true;`
wasn't there.

### Additional context
```
:~$ sudo systemctl status virtualbox.service 
○ virtualbox.service - VirtualBox Guest Services
     Loaded: loaded (/etc/systemd/system/virtualbox.service; enabled; preset: enabled)
     Active: inactive (dead)

avril 05 12:45:58 ThinkPadT470 systemd[1]: Dependency failed for VirtualBox Guest Services.
avril 05 12:45:58 ThinkPadT470 systemd[1]: virtualbox.service: Job virtualbox.service/start failed with result 'dependency'.
avril 05 12:48:49 ThinkPadT470 systemd[1]: Dependency failed for VirtualBox Guest Services.
avril 05 12:48:49 ThinkPadT470 systemd[1]: virtualbox.service: Job virtualbox.service/start failed with result 'dependency'.
avril 05 12:56:41 ThinkPadT470 systemd[1]: Dependency failed for VirtualBox Guest Services.
avril 05 12:56:41 ThinkPadT470 systemd[1]: virtualbox.service: Job virtualbox.service/start failed with result 'dependency'.
avril 05 12:58:55 ThinkPadT470 systemd[1]: Dependency failed for VirtualBox Guest Services.
avril 05 12:58:55 ThinkPadT470 systemd[1]: virtualbox.service: Job virtualbox.service/start failed with result 'dependency'.
avril 05 13:05:24 ThinkPadT470 systemd[1]: Dependency failed for VirtualBox Guest Services.
avril 05 13:05:24 ThinkPadT470 systemd[1]: virtualbox.service: Job virtualbox.service/start failed with result 'dependency'.
:~$ sudo systemctl status dev-vboxguest.device
○ dev-vboxguest.device - /dev/vboxguest
     Loaded: loaded
     Active: inactive (dead)

avril 05 12:48:49 ThinkPadT470 systemd[1]: dev-vboxguest.device: Job dev-vboxguest.device/start failed with result 'timeout'.
avril 05 12:56:41 ThinkPadT470 systemd[1]: dev-vboxguest.device: Job dev-vboxguest.device/start timed out.
avril 05 12:56:41 ThinkPadT470 systemd[1]: Timed out waiting for device /dev/vboxguest.
avril 05 12:56:41 ThinkPadT470 systemd[1]: dev-vboxguest.device: Job dev-vboxguest.device/start failed with result 'timeout'.
avril 05 12:58:55 ThinkPadT470 systemd[1]: dev-vboxguest.device: Job dev-vboxguest.device/start timed out.
avril 05 12:58:55 ThinkPadT470 systemd[1]: Timed out waiting for device /dev/vboxguest.
avril 05 12:58:55 ThinkPadT470 systemd[1]: dev-vboxguest.device: Job dev-vboxguest.device/start failed with result 'timeout'.
avril 05 13:05:24 ThinkPadT470 systemd[1]: dev-vboxguest.device: Job dev-vboxguest.device/start timed out.
avril 05 13:05:24 ThinkPadT470 systemd[1]: Timed out waiting for device /dev/vboxguest.
avril 05 13:05:24 ThinkPadT470 systemd[1]: dev-vboxguest.device: Job dev-vboxguest.device/start failed with result 'timeout'.

```

### Notify maintainers
@svanderburg @FriedrichAltheide @blitz 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.01 MiB download, 0.05 MiB unpacked):
  /nix/store/10i1kjjq5szjn1gp6418x8bc1hswqc90-stdenv-linux
copying path '/nix/store/10i1kjjq5szjn1gp6418x8bc1hswqc90-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.84, NixOS, 23.11 (Tapir), 23.11.5833.1487bdea619e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/301808
