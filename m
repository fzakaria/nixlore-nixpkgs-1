From: "0n-s" <0n-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `steam-run` fails to start Team Fortress 2 dedicated server (regression)
Date: Tue, 17 Sep 2024 08:18:08 +0000
Message-ID: <342481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342481
X-GitHub-Login: 0n-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The Team Fortress 2 dedicated server (**not** the in-game server) stopped launching through `steam-run` after https://github.com/NixOS/nixpkgs/pull/340710.  Here is the log:
```
$ steam-run ./srcds_run -console -game tf -nobreakpad -nominidumps -norestart -strictportbind +sv_pure 2 +map cp_sunshine +sv_lan 1
Auto detecting CPU
Using default binary: ./srcds_linux

WARNING: Failed to load 32-bit libtinfo.so.5 or libncurses.so.5.
  Please install (lib32tinfo5 / ncurses-libs.i686 / equivalent) to enable readline.

Using shader api: shaderapiempty_srv.so
Loaded 11596 VPK file hashes from /tf2/tf/tf2_textures.vpk for pure server operation.
Loaded 11596 VPK file hashes from /tf2/tf/tf2_textures.vpk for pure server operation.
Loaded 480 VPK file hashes from /tf2/tf/tf2_sound_vo_english.vpk for pure server operation.
Loaded 480 VPK file hashes from /tf2/tf/tf2_sound_vo_english.vpk for pure server operation.
Loaded 1344 VPK file hashes from /tf2/tf/tf2_sound_misc.vpk for pure server operation.
Loaded 1344 VPK file hashes from /tf2/tf/tf2_sound_misc.vpk for pure server operation.
Loaded 2878 VPK file hashes from /tf2/tf/tf2_misc.vpk for pure server operation.
Loaded 2878 VPK file hashes from /tf2/tf/tf2_misc.vpk for pure server operation.
Loaded 2878 VPK file hashes from /tf2/tf/tf2_misc.vpk for pure server operation.
Loaded 1232 VPK file hashes from /tf2/hl2/hl2_textures.vpk for pure server operation.
Loaded 574 VPK file hashes from /tf2/hl2/hl2_sound_vo_english.vpk for pure server operation.
Loaded 383 VPK file hashes from /tf2/hl2/hl2_sound_misc.vpk for pure server operation.
Loaded 450 VPK file hashes from /tf2/hl2/hl2_misc.vpk for pure server operation.
Loaded 450 VPK file hashes from /tf2/hl2/hl2_misc.vpk for pure server operation.
Loaded 5 VPK file hashes from /tf2/platform/platform_misc.vpk for pure server operation.
Loaded 5 VPK file hashes from /tf2/platform/platform_misc.vpk for pure server operation.
server_srv.so loaded for "Team Fortress"
Could not load: replay_srv.so
FATAL ERROR: Could not load: replay_srv.so
```
So what happened with `replay_srv.so`? Well…:
```
$ lddtree bin/replay_srv.so 
bin/replay_srv.so (interpreter => None)
    libtier0_srv.so => None
    libvstdlib_srv.so => None
    libcurl-gnutls.so.4 => None ← now missing!
    libm.so.6 => None
    libdl.so.2 => None
    libstdc++.so.6 => None
    libpthread.so.0 => None
    ld-linux.so.2 => None
    libc.so.6 => None
```
Emphasis mine.

### Steps To Reproduce
Steps to reproduce the behavior:

0. [Download the TF2 dedicated server](https://wiki.teamfortress.com/wiki/Linux_dedicated_server#Download_the_Server) (no Steam account needed, & substitute `steamcmd.sh` with steamcmd from nixpkgs)
1. Run the TF2 dedicated server with `steam-run`, e.g. with: `steam-run ./srcds_run -console -game tf +sv_lan 1 +map cp_granary` (`s/srcds_run/srcds_run_64/` for the 64-bit dedicated server, which this also occurs with)

### Expected behavior
The server should start.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers
@K900 (made the change)

Not sure who the other maintainers of the whole `steam-run` thing are.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.9, NixOS, 24.11 (Vicuna), 24.11pre681973.99dc8785f6a0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/342481
