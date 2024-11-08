From: "alazyworkaholic" <alazyworkaholic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Suspend occurs after runing systemctl mask suspend.target
Date: Fri, 08 Nov 2024 03:30:13 +0000
Message-ID: <354385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354385
X-GitHub-Login: alazyworkaholic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Masking suspend or other power states via systemctl does not prevent a change in power state.
In fact, the system suspends even after disabling suspend and while actively using the system via ssh.

### Steps To Reproduce
1) Run as root: `systemctl --runtime mask sleep.target suspend.target hybrid-sleep.target hibernate.target`
or
1) Run as root `systemctl disable sleep.target`
then
2) Wait, or use the system (e.g. actively edit a text file, doesn't matter)
3) System suspends

### Expected behavior
I expect the system will not suspend.

### Additional context
This occurs when I've ssh'd into the system that is sitting at GDM login screen.
This was reported fixed [here](https://github.com/NixOS/nixpkgs/issues/79437) but I still have a problem.
Terminal output:
```
[root@nixos:~]# systemctl --runtime mask sleep.target suspend.target hybrid-sleep.target hibernate.target
Created symlink /run/systemd/system/sleep.target → /dev/null.
Created symlink /run/systemd/system/suspend.target → /dev/null.
Created symlink /run/systemd/system/hybrid-sleep.target → /dev/null.
Created symlink /run/systemd/system/hibernate.target → /dev/null.

[root@nixos:~]# systemctl --runtime status sleep.target suspend.target hybrid-sleep.target hibernate.target
○ sleep.target - Sleep
     Loaded: loaded (/etc/systemd/system/sleep.target; enabled-runtime; preset: enabled)
     Active: inactive (dead) since Thu 2024-11-07 22:16:38 EST; 9min ago
       Docs: man:systemd.special(7)

Nov 07 22:09:31 nixos systemd[1]: Reached target Sleep.
Nov 07 22:16:38 nixos systemd[1]: Stopped target Sleep.

○ suspend.target - Suspend
     Loaded: loaded (/etc/systemd/system/suspend.target; enabled-runtime; preset: enabled)
     Active: inactive (dead) since Thu 2024-11-07 22:16:38 EST; 9min ago
       Docs: man:systemd.special(7)

Nov 07 22:16:38 nixos systemd[1]: Reached target Suspend.
Nov 07 22:16:38 nixos systemd[1]: Stopped target Suspend.

○ hybrid-sleep.target - Hybrid Suspend+Hibernate
     Loaded: loaded (/etc/systemd/system/hybrid-sleep.target; enabled-runtime; preset: enabled)
     Active: inactive (dead)
       Docs: man:systemd.special(7)

○ hibernate.target - System Hibernation
     Loaded: loaded (/etc/systemd/system/hibernate.target; enabled-runtime; preset: enabled)
     Active: inactive (dead)
       Docs: man:systemd.special(7)
```
Note that the system suspended after running the first command to mask the targets.

### Notify maintainers
Dunno who.

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.52, NixOS, 24.05 (Uakari), 24.05.5385.1719f27dd95f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"home-manager-24.05.tar.gz, nixos-24.05, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/354385
