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
Message-ID: <20261211134023.e3P52Gq4sRubGr9hMiMXpeE0CXO7mPiDZ-fUQZN89s8@z>

One thing I was wondering, has anyone gotten the xdg portal to work (see [here](https://docs.noctalia.dev/luciole/file-picker/?section=file-picker-on-nixos#file-picker-on-nixos))? Because it seems it's not working with a config like:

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

The nixos-unstable luciole does seem to ship a portal:
```
❯ find /nix/store -path '*/share/xdg-desktop-portal/portals/*.portal' | grep luciole
/nix/store/wf8dhkvnh86jrkjz5jf0xi4kbcdhl37y-luciole-1.1.0/share/xdg-desktop-portal/portals/luciole.portal
/nix/store/f0g1b9gnh99a2ka1cxfl635z3ghsh9g5-system-path/share/xdg-desktop-portal/portals/luciole.portal
/nix/store/pzlwbbh9km8sc7n5d4pj6k64y1ph4p1j-system-path/share/xdg-desktop-portal/portals/luciole.portal
/nix/store/dsxzvj4yy8v4pqx32g1c518lwkqlixyf-system-path/share/xdg-desktop-portal/portals/luciole.portal
```
But it seems the configuration is different from the upstream docs?
