From: "vacy" <vacy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/systemd-automounts: might cause orphaned mount units -> inhibiting switch generations
Date: Mon, 14 Apr 2025 09:05:31 +0000
Message-ID: <398523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398523
X-GitHub-Login: vacy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TLDR: its not the automount module, but I dont know what to blame, thatfor I didnt update the report yet. please check for my comment posted below.

### Nixpkgs version

- Stable (24.11)

### Describe the bug

I tried to add a mount point to a samba share, I had some wrong config in there and samba/cifs failed to apply it. Thatfor I tried to revert back the config and not have that mountpoint at all.

But somehow the *.mount unit gets orphaned and I get this error on generation switch:
```
restarting sysinit-reactivation.target
Error: Failed to get unit tomb.mount

Caused by:
    Unit tomb.mount not loaded.
```

A reboot fixes this issue - obviously :)


### Steps to reproduce

1. example config that causes my problem
_notice that noatime and nodiratime are no valid options for a cifs mount._

```
  fileSystems."/tomb" = {
    device = "//nax/tomb";
    fsType = "cifs";
    options = [ "x-systemd.automount,noatime,nodiratime,x-systemd.idle-timeout=60,x-systemd.device-timeout=5s,x-systemd.mount-timeout=5s, noauto, user=user,credentials=/home/user/.smb-secrets,workgroup=lan,uid=1000,gid=100"  ];
  };
```

2. apply the config via rebuild
3. Now you either remove that config or you just remove noatime,nodiratime and get different results:


if you've removed the config, your output will be:

```
restarting sysinit-reactivation.target
Error: Failed to get unit tomb.mount

Caused by:
    Unit tomb.mount not loaded.
```
```
↳ systemctl list-units  | grep tomb
14.04.2025 10:55:12

● tomb.automount                not-found active waiting   tomb.automount
```

if you've removed the options noatime,nodiratime, your output will be:

```
restarting sysinit-reactivation.target
Error: Failed to open unit file /nix/store/w4swyfcxj7i8ak2kdv2dpwd4nmlh9vin-nixos-system-nixtop-desktop-24.11.20250412.26d499f/etc/systemd/system/tomb.mount

Caused by:
    No such file or directory (os error 2)
```
```
↳ systemctl list-units  | grep tomb
14.04.2025 10:57:00

  tomb.automount                   loaded active waiting   tomb.automount

```


### Expected behaviour

the generation switch is expected to apply the config with the changed or removed (auto)mount unit

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I had a quick chat with @ElvishJerricco on matrix, his thoughts on this:

> The code we use to switch between generations without rebooting is really complicated
> and has a lot of dedicated special handling for different systemd unit types
> it sounds like it's just not considering automounts robustly

### System metadata


this path will be fetched (0.02 MiB download, 0.06 MiB unpacked):
  /nix/store/szfi0xd0cwdaldhkp8vlgi7jfv662nmd-stdenv-linux
copying path '/nix/store/szfi0xd0cwdaldhkp8vlgi7jfv662nmd-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.87, NixOS, 24.11 (Vicuna), 24.11.20250412.26d499f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - nixpkgs: `/nix/store/hzaj4d6ari2wq2cbg1j60n9zw42gnshy-source`


### Notify maintainers

@ElvishJerricco

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/398523
