From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: run0 doesn't set envvars from PAM (like doas)
Date: Thu, 10 Oct 2024 09:01:32 +0000
Message-ID: <347697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347697
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Only the interactive `run0` session displays non-ASCII symbols properly, the non-interactive doesn't. Also it falls back to English/C locale, despite `run0 printenv` showing the same locale as usual.

### Steps To Reproduce
Steps to reproduce the behavior:
1. run `ls` in a directory with file names in, say, Cyrillic and a program that is Russified (like `df -h`)
2. repeat 1 with prepending `run0` to each command
3. repeat 1 in an interactive `run0` session

### Expected behavior
`run0` shouldn't change locale settings, just like sudo.

### Pastes
```console
~
❯ run0
==== AUTHENTICATING FOR org.freedesktop.systemd1.manage-units ====
Authentication is required to manage system services or other units.
Authenticating as: acid
Password:
==== AUTHENTICATION COMPLETE ====
root in /home/acid
❯ ls
 ardour                        nvim-cmp.cast   src     Документы      'Рабочий стол'
 Documents                     olbackup        Sync    Загрузки        Шаблоны
 iso                           olbackup2       www     Изображения
 kernel-report                 org             бекуп   Музыка
'Me 4 Me [Kbt_ltV-9H8].webm'   prog            Видео   Общедоступные
root in /home/acid
❯
~ took 7s
❯ run0 ls
==== AUTHENTICATING FOR org.freedesktop.systemd1.manage-units ====
Authentication is required to manage system services or other units.
Authenticating as: acid
Password:
==== AUTHENTICATION COMPLETE ====
 Documents
'Me 4 Me [Kbt_ltV-9H8].webm'
 Sync
 ardour
 iso
 kernel-report
 nvim-cmp.cast
 olbackup
 olbackup2
 org
 prog
 src
 www
''$'\320\222\320\270\320\264\320\265\320\276'
''$'\320\224\320\276\320\272\321\203\320\274\320\265\320\275\321\202\321\213'
''$'\320\227\320\260\320\263\321\200\321\203\320\267\320\272\320\270'
''$'\320\230\320\267\320\276\320\261\321\200\320\260\320\266\320\265\320\275\320\270\321\217'
''$'\320\234\321\203\320\267\321\213\320\272\320\260'
''$'\320\236\320\261\321\211\320\265\320\264\320\276\321\201\321\202\321\203\320\277\320\275\321\213\320\265'
#...
```
### Additional context
First reported in https://github.com/systemd/systemd/issues/34682, turned out to be locale-/distro-specific (one of maintainers uses Fedora and doesn't have that issue). More pastes (long ones) there.

### Notify maintainers
@flokli i guess

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.53, NixOS, 24.11 (Vicuna), 24.11.20241004.bc947f5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/acid/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/acid/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/acid/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/acid/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/cfl6rqw64ndbh2m0qapg410jf4xmycia-lix-2.91.0/share`
 - channels(root): `""`
 - nixpkgs: `/nix/store/sdzpqjwx7pdx6lsq6llyfqqf7hspp83c-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/347697
