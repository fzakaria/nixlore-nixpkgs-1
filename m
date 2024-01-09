From: "witchof0x20" <witchof0x20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: steam, xivlauncher: Time in game for FFXIV (XIVLauncher) and FFXI (steam) is incorrectly reported
Date: Tue, 09 Jan 2024 20:10:54 +0000
Message-ID: <279893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279893
X-GitHub-Login: witchof0x20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
FFXIV and FFXI seem to incorrectly report the local time. This issue seems entirely isolated to NixOS users, and in all cases, Steam's runtime is involved.

### Steps To Reproduce
Steps to reproduce the behavior:
1. use nixos-unstable
2. nix-shell -p xivlauncher 
3. Launch the game
4. View the local time and system time via the top bar

This also occurs in Final Fantasy XI (a completely different game) via Steam.
1. launch steam
2. Launch Final Fantasy XI
3. View local time via the chat log


### Expected behavior
Time is reported correctly

### Additional context

XIVLauncher distributes its own WINE, optimized for XIV. Relaunching XIVLauncher without steam-run in the wrapper, and using a NixOS wine does not have this issue.

The same issue occurs in XI, though it is using proton. I believe this bug is somewhere in steam-run

Currently talking to XIVLauncher folks to see if we can shed some light on *why* this happens, but we are fairly confident it is a NixOS issue given that only NixOS users of xivl have reported it.

Potentially related issues: 
* https://github.com/ValveSoftware/steam-for-linux/issues/5609
* https://github.com/NixOS/nixpkgs/issues/44254

### Notify maintainers
@jagajaga @jonringer  @sersorrel  @witchof0x20 


### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.69, NixOS, 23.11 (Tapir), 23.11.20240103.b0b2c54`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(jade): `""`
 - channels(root): `""`
 - nixpkgs: `/nix/store/lgwgz45xgp04xspicd2xkkhb0krq5j2a-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/279893
