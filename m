From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome & nixos/gdm: migration out of x11
Date: Sat, 24 May 2025 09:11:10 +0000
Message-ID: <392804.rc2105766105@nixpkgs.nixlore.dev>
In-Reply-To: <392804.patch.0b504d027a80@nixpkgs.nixlore.dev>
References: <392804@nixpkgs.nixlore.dev> <392804.patch.0b504d027a80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392804#discussion_r2105766105
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/gdm.nix b/nixos/modules/services/display-managers/gdm.nix

https://github.com/NixOS/nixpkgs/blob/fe5b2f689e7a5ebd48b45ff68c41b2161e27fb4b/nixos/modules/services/display-managers/gdm.nix#L17

cfg used to be `config.services.xserver.displayManager` which had a subattr setupCommands, but `config.services.displayManager.setupCommands` doesn't exist, unfortunately.


```

       error: attribute 'setupCommands' missing
       at /home/runner/.cache/nixpkgs-review/pr-392804/nixpkgs/nixos/modules/services/display-managers/gdm.nix:17:9:
           16|   xSessionWrapper =
           17|     if (cfg.setupCommands == "") then
             |         ^
           18|       null
```

so you need to replace `cfg.setupCommands` with `config.services.xserver.displayManager.setupCommands`.
