From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SDL_mixer: Can't load mod files anymore, "Unrecognized audio format"
Date: Thu, 12 Dec 2024 17:21:40 +0000
Message-ID: <364660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364660
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Trying to run `vectoroids` errors out:
```
Error: I could not load the music file:
/nix/store/bl6rppn4pn952hnwsrwxp6m9pdd87x7z-vectoroids-1.1.0/share/vectoroids/music/decision.s3m
The Simple DirectMedia error that occured was:
Unrecognized music format
```
The cause for that seems to be that `SDL_mixer` isn't getting compiled with support for mod files anymore, because it uses `libmikmod-config` which isn't on the `PATH` due to `strictDeps`:
```
checking for libmikmod-config... no
configure: WARNING: *** Unable to find MikMod library (http://mikmod.raphnet.net/)
configure: WARNING: MOD support disabled
```
Started happening after https://github.com/NixOS/nixpkgs/commit/3682b4386b1e60a60f75836435380eef3bdbc77c added `strictDeps = true`. An easy workaround that doesn't involve disabling it again would be to switch to using `libmodplug` (or maybe better yet, `libopenmpt-modplug`) and passing `--enable-music-mod-modplug`, which gets found via pkg-config just fine. Only thing is that [this include here](https://github.com/libsdl-org/SDL_mixer/blob/1a14d94ed4271e45435ecb5512d61792e1a42932/music_modplug.h#L3) needs to be for `<libmodplug/modplug.h>` instead, then everything builds & runs seemingly fine.

## Steps To Reproduce

Steps to reproduce the behavior:

1. `nix-build -A vectoroids`
2. `vectoroids`
3. Game crashes, displaying the message shown earlier.

## Expected behavior

`vectoroids` should be able to play its ScreamTracker III module just fine via SDL_mixer.

## Screenshots

n/a

## Additional context

n/a

## Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.63, NixOS, 24.11 (Vicuna), 24.11.710050.62c435d93bf0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/puna/.config/nix/nix.conf:/nix/store/crqwgp8vrdqgvsvgr28278kx8dkz84gn-elementary-default-settings-7.1.0/etc/nix/nix.conf:/nix/store/lmvsp5yp7fchc794awr9i0qbli7z9vhf-elementary-session-settings-8.0.1/etc/xdg/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/puna/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/puna/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/puna/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/store/886qfi98h8b91lqdjf2nzxyqa3lnv8hl-gnome-settings-daemon-47.1/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/bimspgs3cpapsbz7a2vi690916fgrvs5-lix-2.91.1/share`
 - channels(bt1cn): `"unstable"`
 - channels(root): `"nixos-24.11, unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
## Notify maintainers

Nobody anymore.
Author of refactor that introduced this: @AndersonTorres

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/364660
