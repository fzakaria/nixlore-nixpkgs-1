From: "Fr4nk1inCs" <Fr4nk1inCs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The pkg whitesur-gtk-theme doesnt work with most apps
Date: Wed, 12 Nov 2025 14:15:06 +0000
Message-ID: <366254.c3522161504@nixpkgs.nixlore.dev>
In-Reply-To: <366254@nixpkgs.nixlore.dev>
References: <366254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366254#issuecomment-3522161504
X-GitHub-Login: Fr4nk1inCs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's my patch:

```nix
{
  config,
  pkgs,
  lib,
  ...
}: let
  enable = config.homeManagerConfig.gui.enable && pkgs.stdenv.isLinux;
  whitesur-gtk-theme =
    (pkgs.whitesur-gtk-theme.override {
      schemeVariants = ["nord"];
    }).overrideAttrs (_: prev: {
      pname = "whitesur-gtk-theme-libadwaita-patch";
      postPatch =
        prev.postPatch
        + ''
          substituteInPlace libs/lib-install.sh --replace-fail '"''${HOME}/.config/gtk-4.0"' '"$out/config/gtk-4.0"'
          substituteInPlace install.sh --replace-fail '"''${libadwaita}"' '"true"'
          substituteInPlace install.sh --replace-fail '"$UID"' '"1"'
        '';
    });
in {
  gtk = {
    inherit enable;
    theme = lib.mkForce {
      name = "WhiteSur-Dark-nord";
      package = whitesur-gtk-theme;
    };
  };

  xdg.configFile = lib.mkIf enable {
    "gtk-4.0/gtk.css" = lib.mkForce {
      source = "${whitesur-gtk-theme}/config/gtk-4.0/gtk.css";
    };
    "gtk-4.0/assets" = lib.mkForce {
      source = "${whitesur-gtk-theme}/config/gtk-4.0/assets";
      recursive = true;
    };
    "gtk-4.0/windows-assets" = lib.mkForce {
      source = "${whitesur-gtk-theme}/config/gtk-4.0/windows-assets";
      recursive = true;
    };
  };
}
```
