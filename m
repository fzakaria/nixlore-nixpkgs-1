From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gtk4 dark theme broken since upgrade to 23.11
Date: Thu, 04 Jul 2024 13:04:08 +0000
Message-ID: <274554.c2208936580@nixpkgs.nixlore.dev>
In-Reply-To: <274554@nixpkgs.nixlore.dev>
References: <274554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274554#issuecomment-2208936580
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@discapes  Thanks for your research, it works well with `environment.sessionVariables.ADW_DISABLE_PORTAL = 1;`.

I tried to make it work on dwm with portals (and without the env var) but it stays light theme, this is what I've tried:

```nix
  home-manager.users.user.dconf.settings."org/gnome/desktop/interface".color-scheme = "prefer-dark";
  xdg.portal.enable = true;
  xdg.portal.extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
```

Can you share your whole hyprland config?
