From: "jocelynthode" <jocelynthode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Balatro demo not working on NixOS steam via Proton
Date: Sun, 19 Nov 2023 14:56:49 +0000
Message-ID: <268518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268518
X-GitHub-Login: jocelynthode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When attempting to launch The Balatro demo I get hit with an SDL error. When launching the game via the Steam flatpak on the same system it works perfectly.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install steam via NixOS
2. Download and run "Balatro demo"
3. Game never starts

### Expected behavior
The game should start

### Additional context

Even setting the `SDL_VIDEODRIVER` to x11 does not fix the issue and on Steam flatpak it works out of the box

Here is the log I get from steam:
```
/bin/sh\0-c\0/home/jocelyn/.local/share/Steam/ubuntu12_32/reaper SteamLaunch AppId=2478080 -- /home/jocelyn/.local/share/Steam/ubuntu12_32/steam-launch-wrapper -- '/home/jocelyn/.local/share/Steam/steamapps/common/SteamLinuxRuntime_sniper'/_v2-entry-point --verb=waitforexitandrun -- '/home/jocelyn/.local/share/Steam/steamapps/common/Proton - Experimental'/proton waitforexitandrun  '/home/jocelyn/.local/share/Steam/steamapps/common/Balatro Demo/Balatro.exe'\0
chdir "/home/jocelyn/.local/share/Steam/steamapps/common/Balatro Demo"
ERROR: ld.so: object '/home/jocelyn/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
ERROR: ld.so: object '/home/jocelyn/.local/share/Steam/ubuntu12_64/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS64): ignored.
ERROR: ld.so: object '/home/jocelyn/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
ERROR: ld.so: object '/home/jocelyn/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
ERROR: ld.so: object '/home/jocelyn/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
pressure-vessel-wrap[5640]: W: "/run/current-system/sw/bin/getent" is unlikely to appear in "/run/host"
pressure-vessel-wrap[5640]: W: Found more than one possible libdrm data directory from provider
/nix/store/807kdsl4mf5h05q3pvz44hwh6j8gg7ly-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so: undefined symbol: g_hash_table_get_keys_as_array
Failed to load module: /nix/store/807kdsl4mf5h05q3pvz44hwh6j8gg7ly-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so
fsync: up and running.
wine: RLIMIT_NICE is <= 20, unable to use setpriority safely
Setting breakpad minidump AppID = 2478080
Steam_SetMinidumpSteamID:  Caching Steam ID:  XXX [API loaded no]
Error: Could not initialize SDL video subsystem (wayland not available)
stack traceback:
        [string "boot.lua"]:777: in function <[string "boot.lua"]:773>
        [C]: at 0x01800af2c0
        [C]: in function 'require'
        [string "boot.lua"]:505: in function <[string "boot.lua"]:380>
        [C]: in function 'xpcall'
        [string "boot.lua"]:787: in function <[string "boot.lua"]:780>
        [C]: in function 'xpcall'
pid 5826 != 5825, skipping destruction (fork without exec?)
Game 2478080 created interface STEAMAPPLIST_INTERFACE_VERSION001 / AppList
Game 2478080 created interface STEAMAPPS_INTERFACE_VERSION008 / Apps
Game 2478080 created interface STEAMHTMLSURFACE_INTERFACE_VERSION_004 / HTMLSurface
Game 2478080 created interface STEAMHTTP_INTERFACE_VERSION002 / HTTP
Game 2478080 created interface STEAMINVENTORY_INTERFACE_V002 / Inventory
Game 2478080 created interface STEAMMUSICREMOTE_INTERFACE_VERSION001 / MusicRemote
Game 2478080 created interface STEAMMUSIC_INTERFACE_VERSION001 / Music
Game 2478080 created interface STEAMPARENTALSETTINGS_INTERFACE_VERSION001 / ParentalSettings
Game 2478080 created interface STEAMREMOTESTORAGE_INTERFACE_VERSION014 / RemoteStorage
Game 2478080 created interface STEAMSCREENSHOTS_INTERFACE_VERSION003 / Screenshots
Game 2478080 created interface STEAMUGC_INTERFACE_VERSION010 / UGC
Game 2478080 created interface STEAMUSERSTATS_INTERFACE_VERSION011 / UserStats
Game 2478080 created interface STEAMVIDEO_INTERFACE_V002 / Video
Game 2478080 created interface SteamController006 / Controller
Game 2478080 created interface SteamFriends015 / Friends
Game 2478080 created interface SteamMatchMaking009 / Matchmaking
Game 2478080 created interface SteamMatchMakingServers002 / MatchmakingServers
Game 2478080 created interface SteamNetworking005 / Networking
Game 2478080 created interface SteamUser019 / User
Game 2478080 created interface SteamUtils009 / Utils
Game 2478080 method call count for IClientAppManager::GetCurrentLanguage : 1
Game 2478080 method call count for IClientAppManager::GetAvailableLanguages : 1
Game 2478080 method call count for IClientAppManager::GetAppInstallState : 2
Game 2478080 method call count for IClientUtils::RecordSteamInterfaceCreation : 22
Game 2478080 method call count for IClientUtils::GetSteamUILanguage : 1
Game 2478080 method call count for IClientUtils::GetAppID : 24
Game 2478080 method call count for IClientUser::GetSteamID : 1
Uploaded AppInterfaceStats to Steam
```
### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.1, NixOS, 23.11 (Tapir), 23.11.20231114.bf744fe`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - channels(jocelyn): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/268518
