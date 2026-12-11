From: "ismay-tue" <ismay-tue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luciole: init at 1.1.0
Date: Fri, 11 Dec 2026 13:40:23 +0000
Message-ID: <589626.c7622297797@nixpkgs.nixlore.dev>
In-Reply-To: <589626@nixpkgs.nixlore.dev>
References: <589626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589626#issuecomment-7622297797
X-GitHub-Login: ismay-tue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211134023.4-sNG4U8tkP-6q60MVuzuVMeshLTFlx-yUaCDBPHExc@z>

One thing I was wondering, has anyone tested the xdg portal (see [here](https://docs.noctalia.dev/luciole/file-picker/?section=file-picker-on-nixos#file-picker-on-nixos))? Because it seems it's not working with a config like:

```nix
      xdg.portal = {
        enable = true;
        config.common = {
          default = "gtk";

          # https://docs.noctalia.dev/luciole/file-picker/?section=file-picker-on-nixos#file-picker-on-nixos
          "org.freedesktop.impl.portal.FileChooser" = "luciole";
        };

        extraPortals = with pkgs; [
          luciole
          xdg-desktop-portal-gtk
        ];
      };
```
