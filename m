From: "zzywysm" <zzywysm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-desktop login is broken
Date: Wed, 09 Oct 2024 02:02:24 +0000
Message-ID: <344911.c2401124814@nixpkgs.nixlore.dev>
In-Reply-To: <344911@nixpkgs.nixlore.dev>
References: <344911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344911#issuecomment-2401124814
X-GitHub-Login: zzywysm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am also seeing this on arm64 NixOS.

I managed to fix this on my plasma6 machine by adding the following to `configuration.nix`:

```
  xdg = {
    autostart.enable = true;
    portal = {
      enable = true;
      extraPortals = [
        pkgs.xdg-desktop-portal
        pkgs.xdg-desktop-portal-gtk
        pkgs.xdg-desktop-portal-kde
      ];
    };
  };

  environment.systemPackages = with pkgs; [
    ...
    xdg-utils
    xdg-desktop-portal
    xdg-desktop-portal-gtk
    xdg-desktop-portal-kde
    ...
  ];

  environment.sessionVariables = {
    XDG_SESSION_TYPE = "wayland";
    XDG_CURRENT_DESKTOP = "KDE";
    XDG_SESSION_DESKTOP = "KDE";
    GTK_USE_PORTAL = "1";
    NIXOS_XDG_OPEN_USE_PORTAL = "1";
  };
```
