From: "Julien76" <Julien76@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_teams-for-linux_1.4.27_=E2=86=92_1.7.4?=
Date: Mon, 15 Jul 2024 09:15:18 +0000
Message-ID: <322636.c2228042102@nixpkgs.nixlore.dev>
In-Reply-To: <322636@nixpkgs.nixlore.dev>
References: <322636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322636#issuecomment-2228042102
X-GitHub-Login: Julien76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ShamrockLee,
I tried building using npm or converting the npm lock file to a yarn.lock but every time the build was failing due to some electron dependency issues.

So in the end, I built it against the appImage as follow:

```nix
{
  pkgs,
  lib,
  ...
}: let
  teams-for-linux-updated = pkgs.appimageTools.wrapType2 rec {
    name = "teams-for-linux";
    src = pkgs.fetchurl {
      url = "https://github.com/IsmaelMartinez/teams-for-linux/releases/download/v1.7.4/teams-for-linux-1.7.4.AppImage";
      hash = "sha256-A4RgpUeC8W5aHEZ/CrjZIVYvkynpfs015Kxo2XlNtlE=";
    };

    desktopItems = [
      (pkgs.makeDesktopItem {
        inherit name;
        exec = name;
        icon = name;
        desktopName = "Microsoft Teams for Linux";
        comment = meta.description;
        categories = ["Network" "InstantMessaging" "Chat"];
      })
    ];

    meta = {
      description = "Unofficial Microsoft Teams client for Linux";
      mainProgram = name;
      homepage = "https://github.com/IsmaelMartinez/teams-for-linux";
      license = lib.licenses.gpl3Only;
      maintainers = with lib.maintainers; [muscaln lilyinstarlight qjoly chvp];
      platforms = lib.platforms.unix;
    };
  };
in {
  home.packages = with pkgs; [
    teams-for-linux-updated
  ];

  xdg.desktopEntries."teams-for-linux" = {
    name = "Microsoft Teams for Linux";
    comment = "Team communication and collaboration software";
    icon = "teams-for-linux";
    type = "Application";
    exec = ''env XDG_CURRENT_DESKTOP="" ${pkgs.teams-for-linux}/bin/teams-for-linux %U'';
    categories = ["Network" "InstantMessaging" "Chat"];
    terminal = true;
  };

  # Add the configuration file for teams-for-linux
  xdg.configFile."teams-for-linux/config.json".source = ./config.json;
}
```

please not that I'm quite new to Nix and I might have done something wrong while trying to build with npm or yarn. Also I used this expression with home-manager so I'm not sure how it'll work without it.
