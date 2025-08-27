From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gamescope cannot be used to launch Steam games
Date: Wed, 27 Aug 2025 00:27:54 +0000
Message-ID: <351516.c3226260352@nixpkgs.nixlore.dev>
In-Reply-To: <351516@nixpkgs.nixlore.dev>
References: <351516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351516#issuecomment-3226260352
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shibahaczix do you have a `/run/current-system/sw/bin/gamescope`?

In case you do, here is the most reliable way to debug the Steam Runtime bubblewrap:

- Make sure your Steam already has “Steam Linux Runtime 3.0 (sniper)” installed, and check in which Steam Library it is installed (the default is `~/.local/share/Steam/steamapps/common/SteamLinuxRuntime_sniper`);
- Add a Non-Steam Game;
- Pick any random executable, like `/bin/sh`;
- Change its properties to look like this (changing sniper location if needed):
  - Target: `"$(ls -d1 $HOME/.local/share/Steam/steamapps/common/SteamLinuxRuntime_sniper/sniper_platform_3.* | tail -1)/files/bin/xterm"`
  - Start In: `/tmp/`
  - Launch Options: `$HOME/.local/share/Steam/steamapps/common/SteamLinuxRuntime_sniper/run-in-sniper %command% -geometry '319x82'`
  - Don't force any compatibility tool;
  - Run “the game”, when you `echo $PATH` inside you should see only `/usr/bin:/bin` and nothing else.

https://github.com/user-attachments/assets/ac868817-dcc3-4ee0-82e6-50773e4936f1

You could, of course, just start a terminal from any game launch options (like `env GAME_CMD="%command%" /run/current-system/sw/bin/alacritty`), but loading a Nix terminal and a Nix shell with your home mounted will bring more than Steam sees normally.

Try opening your gamescope from there. `/nix`, `/run/current-system`, and `/home` are identical to your system. If you have `/opt` that will be mounted as well, you can add gamescope to it:
```nix
  fileSystems."/opt/gamescope" = {
    device = pkgs.gamescope.outPath;
    fsType = "none";
    options = [ "bind" "ro" "x-gvfs-hide" ];
  };
```
But this is probably overengineering.
