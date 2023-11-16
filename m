From: "langfingaz" <langfingaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Option `boot.tmp.cleanOnBoot` results in syslog entry `Duplicate line for path "/tmp"`
Date: Thu, 16 Nov 2023 10:00:21 +0000
Message-ID: <267857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267857
X-GitHub-Login: langfingaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When I add `boot.tmp.cleanOnBoot = true;` to my NixOS configuration, I get the following message in my syslog:

```
U Wed Nov 15 14:09:58 2023 p5 systemd-tmpfiles-setup.service systemd-tmpfiles[1284]: /etc/tmpfiles.d/tmp.conf:11: Duplicate line for path "/tmp", ignoring.
```

### Steps To Reproduce

Steps to reproduce the behavior:
1. Add the above NixOS option.
2. Rebuild your system.
3. Reboot and check your syslog:

```console
[user@system:~]$ journalctl -b --unit systemd-tmpfiles-setup.service
Nov 14 18:09:41 yodaTux systemd[1]: Starting Create Volatile Files and Directories...
Nov 14 18:09:41 yodaTux systemd-tmpfiles[963]: /etc/tmpfiles.d/tmp.conf:11: Duplicate line for path "/tmp", ignoring.
Nov 14 18:09:41 yodaTux systemd[1]: Finished Create Volatile Files and Directories.
```

### Expected behavior

There should be no warning about duplicate tempfiles configuration.

### Additional context

These two config files are probably in conflict:

```console
[user@system:~]$ cat 00-nixos.conf | grep ' /tmp ' 
D! /tmp 1777 root root
[user@system:~]$ cat tmp.conf | grep ' /tmp ' 
q /tmp 1777 root root 10d
```

I am using `systemd-boot`.

### Notify maintainers

@SuperSandro2000 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.1, NixOS, 23.05 (Stoat), 23.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.6`
 - channels(root): `"nixos-23.05"`
 - channels(yoda): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/267857
