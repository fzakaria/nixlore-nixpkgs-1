From: "johnnyfleet" <johnnyfleet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: heroic: seems to try and launch /usr/bin/umu-run
Date: Fri, 11 Jul 2025 20:44:30 +0000
Message-ID: <424418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424418
X-GitHub-Login: johnnyfleet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Hi there - I've recently installed heroic to play some games. However when I tried to run the button changes to playing for about 5-10 seconds then goes back to 'play'. There is a never any other screen/popup. 

I ran heroic from the terminal to check log output and say this info:

``` bash
(08:39:05) INFO:    [Legendary]:        Launching Jurassic World Evolution 2: HEROIC_APP_NAME=70883ed009994efe86d00a5fb8f2b52e HEROIC_APP_RUNNER=legendary GAMEID=umu-0 HEROIC_APP_SOURCE=epic STORE=egs STEAM_COMPAT_INSTALL_PATH=/home/john/Games/Heroic/JWE2 LD_PRELOAD= STEAM_COMPAT_CLIENT_INSTALL_PATH=/home/john/.steam/steam WINEPREFIX="/home/john/Games/Heroic/Prefixes/default/Jurassic World Evolution 2" STEAM_COMPAT_DATA_PATH="/home/john/Games/Heroic/Prefixes/default/Jurassic World Evolution 2" PROTONPATH=/home/john/.config/heroic/tools/proton/GE-Proton9-25 WINE_FULLSCREEN_FSR=0 PROTON_ENABLE_NVAPI=1 DXVK_NVAPI_ALLOW_OTHER_DRIVERS=1 PROTON_EAC_RUNTIME=/home/john/.config/heroic/tools/runtimes/eac_runtime PROTON_BATTLEYE_RUNTIME=/home/john/.config/heroic/tools/runtimes/battleye_runtime STEAM_COMPAT_APP_ID=0 SteamAppId=0 SteamGameId=heroic-JWE2 PROTON_LOG_DIR=/home/john LEGENDARY_CONFIG_PATH=/home/john/.config/heroic/legendaryConfig/legendary /nix/store/z3h0wlsiikyy6gfbhp02wnwin9j33jqq-heroic-unwrapped-2.17.2/opt/heroic/resources/app.asar.unpacked/build/bin/x64/linux/legendary launch 70883ed009994efe86d00a5fb8f2b52e --no-wine --wrapper "/usr/bin/umu-run" --language en --override-exe /home/john/Games/Heroic/JWE2/JWE2.exe
```

The interesting point is the LEGENDARY_CONFIG_PATH having ** --wrapper "/usr/bin/umu-run" --language en** in it, meaning its trying to call umu-run outside of the nix store. 

If I disable umu from the game settings (Game Settings > Advanced > Disable umu)  and run again the games launches successfully with the following in the logs:


``` bash
(08:39:53) INFO:    [Legendary]:        Launching Jurassic World Evolution 2: HEROIC_APP_NAME=70883ed009994efe86d00a5fb8f2b52e HEROIC_APP_RUNNER=legendary GAMEID=umu-0 HEROIC_APP_SOURCE=epic STORE=egs STEAM_COMPAT_INSTALL_PATH=/home/john/Games/Heroic/JWE2 LD_PRELOAD= STEAM_COMPAT_CLIENT_INSTALL_PATH=/home/john/.steam/steam WINEPREFIX="/home/john/Games/Heroic/Prefixes/default/Jurassic World Evolution 2" STEAM_COMPAT_DATA_PATH="/home/john/Games/Heroic/Prefixes/default/Jurassic World Evolution 2" PROTONPATH=/home/john/.config/heroic/tools/proton/GE-Proton9-25 WINE_FULLSCREEN_FSR=0 PROTON_ENABLE_NVAPI=1 DXVK_NVAPI_ALLOW_OTHER_DRIVERS=1 PROTON_EAC_RUNTIME=/home/john/.config/heroic/tools/runtimes/eac_runtime PROTON_BATTLEYE_RUNTIME=/home/john/.config/heroic/tools/runtimes/battleye_runtime STEAM_COMPAT_APP_ID=0 SteamAppId=0 SteamGameId=heroic-JWE2 PROTON_LOG_DIR=/home/john LEGENDARY_CONFIG_PATH=/home/john/.config/heroic/legendaryConfig/legendary /nix/store/z3h0wlsiikyy6gfbhp02wnwin9j33jqq-heroic-unwrapped-2.17.2/opt/heroic/resources/app.asar.unpacked/build/bin/x64/linux/legendary launch 70883ed009994efe86d00a5fb8f2b52e --no-wine --wrapper "/home/john/.local/share/Steam/steamapps/common/SteamLinuxRuntime_sniper/_v2-entry-point -- "/home/john/.config/heroic/tools/proton/GE-Proton9-25/proton" waitforexitandrun" --language en --override-exe /home/john/Games/Heroic/JWE2/JWE2.exe
```

Seems like may need to override the location somehow for umu-run. 

### Steps to reproduce

1. Install heroic (I did via home manager)

``` json
home.packages = with pkgs; [
    heroic
];
```

2. Launch heroic
3. Install and launch game as normal - no response, button goes back to play after a while
4. Game Settings > Advanced > check disable umu.
5. Run game again - success. 


### Expected behaviour

Heroic launches game succesfully - probably references umu-run within nix-store. 

### Screenshots

_No response_

### Relevant log output

```console
(08:39:00) INFO:    [Backend]:          Launching Jurassic World Evolution 2 (70883ed009994efe86d00a5fb8f2b52e)
(08:39:00) INFO:    [Backend]:          Downloading saves for Jurassic World Evolution 2
(08:39:00) INFO:    [Legendary]:        Syncing saves for Jurassic World Evolution 2: LEGENDARY_CONFIG_PATH=/home/john/.config/heroic/legendaryConfig/legendary /nix/store/z3h0wlsiikyy6gfbhp02wnwin9j33jqq-heroic-unwrapped-2.17.2/opt/heroic/resources/app.asar.unpacked/build/bin/x64/linux/legendary sync-saves 70883ed009994efe86d00a5fb8f2b52e --skip-upload --save-path "/home/john/Games/Heroic/Prefixes/default/Jurassic World Evolution 2/drive_c/users/steamuser/Saved Games/Frontier Developments/Jurassic World Evolution 2/4213fdda53ea4707aca9d8b9c3ac0b63" -y
(08:39:00) INFO:    [Backend]:          Preventing machine to sleep
(08:39:02) INFO:    [Legendary]:        installed.json updated, refreshing library
(08:39:02) INFO:    [Legendary]:        installed.json updated, refreshing library
(08:39:02) INFO:    [Backend]:          Saves for Jurassic World Evolution 2 downloaded
(08:39:02) INFO:    [Backend]:          Preventing display from sleep
(08:39:02) INFO:    [Backend]:          Checking if wine version exists: Proton - GE-Proton9-25
(08:39:02) DEBUG:   [Backend]:          Checking if we should toggle Shader Pre-Caching
(08:39:02) DEBUG:   [Backend]:          Checking if we should toggle Shader Pre-Caching
(08:39:02) INFO:    [Backend]:          Preventing machine to sleep
(08:39:02) INFO:    [Backend]:          Checking if wine version exists: Proton - GE-Proton9-25
(08:39:02) INFO:    [Backend]:          Checking if wine version exists: Proton - GE-Proton9-25
(08:39:02) INFO:    [Backend]:          Checking if wine version exists: Proton - GE-Proton9-25
(08:39:02) DEBUG:   [Backend]:          Running Wine command: createprefix
(08:39:05) INFO:    [Legendary]:        Launching Jurassic World Evolution 2: HEROIC_APP_NAME=70883ed009994efe86d00a5fb8f2b52e HEROIC_APP_RUNNER=legendary GAMEID=umu-0 HEROIC_APP_SOURCE=epic STORE=egs STEAM_COMPAT_INSTALL_PATH=/home/john/Games/Heroic/JWE2 LD_PRELOAD= STEAM_COMPAT_CLIENT_INSTALL_PATH=/home/john/.steam/steam WINEPREFIX="/home/john/Games/Heroic/Prefixes/default/Jurassic World Evolution 2" STEAM_COMPAT_DATA_PATH="/home/john/Games/Heroic/Prefixes/default/Jurassic World Evolution 2" PROTONPATH=/home/john/.config/heroic/tools/proton/GE-Proton9-25 WINE_FULLSCREEN_FSR=0 PROTON_ENABLE_NVAPI=1 DXVK_NVAPI_ALLOW_OTHER_DRIVERS=1 PROTON_EAC_RUNTIME=/home/john/.config/heroic/tools/runtimes/eac_runtime PROTON_BATTLEYE_RUNTIME=/home/john/.config/heroic/tools/runtimes/battleye_runtime STEAM_COMPAT_APP_ID=0 SteamAppId=0 SteamGameId=heroic-JWE2 PROTON_LOG_DIR=/home/john LEGENDARY_CONFIG_PATH=/home/john/.config/heroic/legendaryConfig/legendary /nix/store/z3h0wlsiikyy6gfbhp02wnwin9j33jqq-heroic-unwrapped-2.17.2/opt/heroic/resources/app.asar.unpacked/build/bin/x64/linux/legendary launch 70883ed009994efe86d00a5fb8f2b52e --no-wine --wrapper "/usr/bin/umu-run" --language en --override-exe /home/john/Games/Heroic/JWE2/JWE2.exe
(08:39:05) INFO:    [Backend]:          Preventing display to sleep
(08:39:08) INFO:    [Backend]:          Stopping Display Power Saver Blocker
(08:39:08) INFO:    [Backend]:          Uploading saves for Jurassic World Evolution 2
(08:39:08) INFO:    [Legendary]:        Syncing saves for Jurassic World Evolution 2: LEGENDARY_CONFIG_PATH=/home/john/.config/heroic/legendaryConfig/legendary /nix/store/z3h0wlsiikyy6gfbhp02wnwin9j33jqq-heroic-unwrapped-2.17.2/opt/heroic/resources/app.asar.unpacked/build/bin/x64/linux/legendary sync-saves 70883ed009994efe86d00a5fb8f2b52e --skip-download --save-path "/home/john/Games/Heroic/Prefixes/default/Jurassic World Evolution 2/drive_c/users/steamuser/Saved Games/Frontier Developments/Jurassic World Evolution 2/4213fdda53ea4707aca9d8b9c3ac0b63" -y
(08:39:08) INFO:    [Frontend]:         Refreshing legendary Library
(08:39:08) INFO:    [Legendary]:        Refreshing library...
(08:39:08) INFO:    [Legendary]:        Refreshing Epic Games...
(08:39:08) INFO:    [Backend]:          Stopping Power Saver Blocker
(08:39:08) INFO:    [Backend]:          Stopping Display Sleep Blocker
(08:39:08) INFO:    [Backend]:          Preventing machine to sleep
(08:39:08) INFO:    [Legendary]:        Running command: LEGENDARY_CONFIG_PATH=/home/john/.config/heroic/legendaryConfig/legendary /nix/store/z3h0wlsiikyy6gfbhp02wnwin9j33jqq-heroic-unwrapped-2.17.2/opt/heroic/resources/app.asar.unpacked/build/bin/x64/linux/legendary list --third-party
(08:39:10) INFO:    [Legendary]:        installed.json updated, refreshing library
(08:39:10) INFO:    [Legendary]:        installed.json updated, refreshing library
(08:39:10) INFO:    [Backend]:          Saves uploaded for Jurassic World Evolution 2
(08:39:10) INFO:    [Backend]:          Stopping Power Saver Blocker
(08:39:12) INFO:    [Legendary]:        Game list updated, got 212 games & DLCs
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.2-zen1, NixOS, 25.11 (Xantusia), 25.11.20250706.1fd8bad`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/i5zbq5by44gz4w1v0kwdcv2d8vacqhd1-source`

### Notify maintainers

@aidalgol 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/424418
