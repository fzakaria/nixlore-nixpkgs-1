From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `man install` reports corrupt index cache
Date: Thu, 08 Feb 2024 21:38:42 +0000
Message-ID: <287316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287316
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
1. (Probably related) Set `documentation.man.generateCaches = true;`
2. Add `pkgs.man` to `systemPackages`
3. Run `sudo nixos-rebuild boot --show-trace --upgrade-all` on nixos-unstable
4. Reboot
5. Run `man install`

### Expected behavior

It should show the `install` man page.

### Additional context

Non-debug log:

```console
❯ man install
/run/current-system/sw/bin/man: bad fetch on multi key install	1
/run/current-system/sw/bin/man: index cache /nix/store/fidcfv3cajncgkh1lbcdvw4d1bz2wjhs-man-cache/index.bt corrupt
```

Debug log:

```console
❯ man --debug install 2> >(sed "s/$USER/username/" >&2)
From the config file /etc/man_db.conf:
  Path `/run/current-system/sw/bin' mapped to mandir `/run/current-system/sw/share/man'.
  Path `/run/wrappers/bin' mapped to mandir `/run/current-system/sw/share/man'.
  Global mandir `/run/current-system/sw/share/man', catdir `/nix/store/fidcfv3cajncgkh1lbcdvw4d1bz2wjhs-man-cache'.
  Global mandir `/run/current-system/sw/share/man', catdir `/var/cache/man/nixos'.
is a tty
using less as pager
path directory /nix/store/n2bpyhy095ghpkg24fvyxhz9n8kfcd95-groff-1.23.0/bin is not in the config file
path directory /nix/store/6z1ssks5dbmc9zs5cczn9qgx28yl8j8y-gzip-1.13/bin is not in the config file
path directory /nix/store/0857mi3r50n6i8vfbww34cwpi0p1v1sp-zstd-1.5.5-bin/bin is not in the config file
path directory /run/wrappers/bin is in the config file
  adding /run/current-system/sw/share/man to manpath
path directory /home/username/.local/share/flatpak/exports/bin is not in the config file
path directory /var/lib/flatpak/exports/bin is not in the config file
path directory /home/username/.nix-profile/bin is not in the config file
path directory /home/username/.local/state/nix/profile/bin is not in the config file
path directory /home/username/.local/state/nix/profile/bin is not in the config file
path directory /etc/profiles/per-user/username/bin is not in the config file
  adding /etc/profiles/per-user/username/share/man to manpath
path directory /nix/var/nix/profiles/default/bin is not in the config file
path directory /run/current-system/sw/bin is in the config file
adding mandatory man directories
add_nls_manpaths(): processing /run/current-system/sw/share/man:/etc/profiles/per-user/username/share/man
checking for locale en_NZ.UTF-8
adding /run/current-system/sw/share/man to manpathlist
adding /etc/profiles/per-user/username/share/man to manpathlist
final search path = /run/current-system/sw/share/man:/etc/profiles/per-user/username/share/man
searching in /run/current-system/sw/share/man, section 1
trying section 1 with globbing
Layout is GNU (1)
update_directory_cache /run/current-system/sw/share/man: miss
matching wildcard in /run/current-system/sw/share/man: man1*
matched: /run/current-system/sw/share/man/man1
update_directory_cache /run/current-system/sw/share/man/man1: miss
matching wildcard in /run/current-system/sw/share/man/man1: install.1*
matched: /run/current-system/sw/share/man/man1/install.1.gz
ult_src: File /run/current-system/sw/share/man/man1/install.1.gz in mantree /run/current-system/sw/share/man
ult_softlink: (/nix/store/7i6gw4f2zy71hzrhcarpgxi7fzfqd2si-coreutils-full-9.4/share/man/man1/install.1.gz)
candidate: 0 0 install /run/current-system/sw/share/man /nix/store/7i6gw4f2zy71hzrhcarpgxi7fzfqd2si-coreutils-full-9.4/share/man/man1/install.1.gz B install 1 1
searching in /etc/profiles/per-user/username/share/man, section 1
trying section 1 with globbing
update_directory_cache /etc/profiles/per-user/username/share/man: miss
matching wildcard in /etc/profiles/per-user/username/share/man: man1*
matched: /etc/profiles/per-user/username/share/man/man1
update_directory_cache /etc/profiles/per-user/username/share/man/man1: miss
matching wildcard in /etc/profiles/per-user/username/share/man/man1: install.1*
update_directory_cache /etc/profiles/per-user/username/share/man: hit
matching wildcard in /etc/profiles/per-user/username/share/man: cat1*
Failed to open /etc/profiles/per-user/username/share/man/index.bt O_RDONLY
searching in /run/current-system/sw/share/man, section n
trying section n with globbing
update_directory_cache /run/current-system/sw/share/man: hit
matching wildcard in /run/current-system/sw/share/man: mann*
update_directory_cache /run/current-system/sw/share/man: hit
matching wildcard in /run/current-system/sw/share/man: catn*
Succeeded in opening /nix/store/fidcfv3cajncgkh1lbcdvw4d1bz2wjhs-man-cache/index.bt O_RDONLY
found 2 names/extensions
multi key lookup (install	1)
/run/current-system/sw/bin/man: bad fetch on multi key install	1
/run/current-system/sw/bin/man: index cache /nix/store/fidcfv3cajncgkh1lbcdvw4d1bz2wjhs-man-cache/index.bt corrupt
```

`man 1 install` *does* work though, so it seems the lookup of the default man page is failing.

Also possibly related, `apropos install` does *not* show "install (1)", but *does* include this:

```console
❯ apropos install | grep '^install '
install (5)          - Download and install node and npm
```

### Notify maintainers

Unknown which package/option is responsible.

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.77, NixOS, 24.05 (Uakari), 24.05pre581229.f8e2ebd66d09`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - channels(username): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/287316
