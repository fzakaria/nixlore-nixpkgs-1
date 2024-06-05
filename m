From: "ailelix" <ailelix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Synology Client: Needing rewrapping with wrapQtAppsHook
Date: Wed, 05 Jun 2024 05:19:56 +0000
Message-ID: <310505.c2148877835@nixpkgs.nixlore.dev>
In-Reply-To: <310505@nixpkgs.nixlore.dev>
References: <310505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310505#issuecomment-2148877835
X-GitHub-Login: ailelix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ailelix when trying to open your dotfiles I get a 404 error, maybe the repo is private?

Sorry that I missed the github emails and temporarily closed that repo due to flake git issues
However, I didn't find the `.SynologyDrive` under my home dir, even after launching the Drive App

Here's my nix config for GTK and QT under Home Manager:
```nix
{ pkgs, ... }:
{
  # Set GTK Theme
  gtk = {
    enable = true;
    theme = {
      package = pkgs.graphite-gtk-theme;
      name = "Graphite-Dark";
    };
    iconTheme = {
      package = pkgs.tela-icon-theme;
      name = "Tela-manjaro-dark";
    };
    font = {
      name = "Noto Sans";
      size = 11;
    };
    # Declare dark mode and fcitx5 to gtk apps
    # Set IM in gtk config instead of env, see:
    # https://fcitx-im.org/wiki/Using_Fcitx_5_on_Wayland
    gtk2.extraConfig = "gtk-im-module=\"fcitx\"";
    gtk3.extraConfig = {
      gtk-application-prefer-dark-theme = 1;
      gtk-im-module = "fcitx";
    };
    gtk4.extraConfig = {
      gtk-application-prefer-dark-theme = 1;
      gtk-im-module = "fcitx";
    };
  };
  # Set QT Theme
  qt = {
    enable = true;
    platformTheme.name = "gtk";
    style = {
      name = "adwaita-dark";
      package = pkgs.adwaita-qt;
    };
  };
}
```

And I have these environment variables set in hyprland:
( HomeManager, `wayland.windowManager.hyprland.env` )
```nix
env = [
  # Toolkit Backend Variables
  "GDK_BACKEND, wayland"
  "SDL_VIDEODRIVER, wayland"
  "CLUTTER_BACKEND, wayland"
  # XDG Specifications
  "XDG_CURRENT_DESKTOP, Hyprland"
  "XDG_SESSION_TYPE, wayland"
  "XDG_SESSION_DESKTOP, Hyprland"
  # QT Variables
  "QT_AUTO_SCREEN_SCALE_FACTOR, 1"
  "QT_QPA_PLATFORM, wayland"
  "QT_WAYLAND_DISABLE_WINDOWDECORATION, 1"
];
```
