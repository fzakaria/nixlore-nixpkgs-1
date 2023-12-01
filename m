From: "itsvic-dev" <itsvic-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 32-bit Source games do not launch properly
Date: Fri, 01 Dec 2023 16:52:52 +0000
Message-ID: <271483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271483
X-GitHub-Login: itsvic-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Team Fortress 2](https://store.steampowered.com/app/440/Team_Fortress_2/) (downloaded via Steam) does not run in NixOS 23.11. It ran fine under NixOS 23.05.

### Additional context
```console
/bin/sh\0-c\0/home/vic/.local/share/Steam/ubuntu12_32/reaper SteamLaunch AppId=440 -- /home/vic/.local/share/Steam/ubuntu12_32/steam-launch-wrapper -- '/home/vic/.local/share/Steam/steamapps/common/Team Fortress 2/hl2.sh' -game tf -steam\0
chdir "/home/vic/.local/share/Steam/steamapps/common/Team Fortress 2"
ERROR: ld.so: object '/home/vic/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
ERROR: ld.so: object '/home/vic/.local/share/Steam/ubuntu12_64/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS64): ignored.
ERROR: ld.so: object '/home/vic/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
ERROR: ld.so: object '/home/vic/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
pid 13955 != 13954, skipping destruction (fork without exec?)
ERROR: ld.so: object '/home/vic/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
ERROR: ld.so: object '/home/vic/.local/share/Steam/ubuntu12_64/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS64): ignored.
src/tcmalloc.cc:278] Attempt to free invalid pointer 0x9e37af0 
/home/vic/.local/share/Steam/steamapps/common/Team Fortress 2/hl2.sh: line 72: 13957 Aborted                 (core dumped) ${GAME_DEBUGGER} "${GAMEROOT}"/${GAMEEXE} "$@"
```
### Notify maintainers

@mkg20001

### Metadata
```console
vic@e6nix ~ % nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.64, NixOS, 23.11 (Tapir), 23.11.928.50aa30a13c4a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/271483
