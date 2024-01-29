From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mathematica: Qt issued a fatal error: Cannot find libdbus-1 in your system to resolve symbol 'dbus_get_local_machine_id'.
Date: Mon, 29 Jan 2024 09:39:08 +0000
Message-ID: <284736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284736
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After installing the package `mathematica-14.0.0`, I cannot run the command `mathematica` due to this error:
```
Qt issued a critical error: Failed to create wl_display (No such file or directory)
Qt issued a fatal error: Cannot find libdbus-1 in your system to resolve symbol 'dbus_get_local_machine_id'.

Qt tried to load plugins from:
/nix/store/1zij32gcf0gm54107p1j2nlr9jzzjkiw-mathematica-14.0.0/libexec/Mathematica/SystemFiles/Libraries/Linux-x86-64/Qt/plugins
/nix/store/1zij32gcf0gm54107p1j2nlr9jzzjkiw-mathematica-14.0.0/libexec/Mathematica/SystemFiles/FrontEnd/Binaries/Linux-x86-64

Mathematica was installed in /nix/store/1zij32gcf0gm54107p1j2nlr9jzzjkiw-mathematica-14.0.0/libexec/Mathematica
/nix/store/1zij32gcf0gm54107p1j2nlr9jzzjkiw-mathematica-14.0.0/libexec/Mathematica/Executables/.mathematica-wrapped: line 138: 180469 Aborted                 (core dumped) "${MathematicaFE}" ${MESA_FLAG} -topDirectory "${TopDirectory}" "$@"
```
The first error about `wl_display` is [expected](https://github.com/NixOS/nixpkgs/pull/245458/files#r1274417418). What is causing the problem is the second error about libdbus-1.

Seems to be the exact same problem as #279311.

My DE is GNOME 45 on X11.

### Notify maintainers

@herberteuler 

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.74, NixOS, 23.11 (Tapir), 23.11.3496.a77ab169a83a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/284736
