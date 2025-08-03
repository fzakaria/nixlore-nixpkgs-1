From: "CharlesAttend" <CharlesAttend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qwerty-fr can't be used as kb_layout in hyprland
Date: Sun, 03 Aug 2025 09:08:56 +0000
Message-ID: <372753.c3148277801@nixpkgs.nixlore.dev>
In-Reply-To: <372753@nixpkgs.nixlore.dev>
References: <372753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372753#issuecomment-3148277801
X-GitHub-Login: CharlesAttend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using KDE and can't set is to work too, I tried every combinaison of layout and variant but can't nixos-rebuild the config

EDIT: 
For anyone looking for a solution I had to do this in `configuration.nix`
```
  services.xserver.xkb = {
    layout = "us_qwerty-fr";
    extraLayouts = {
      us_qwerty-fr = {
        description = "desc";
        languages = [ "eng" ];
        symbolsFile = "${pkgs.qwerty-fr}/share/X11/xkb/symbols/us_qwerty-fr";
      };
    };
  };
```
