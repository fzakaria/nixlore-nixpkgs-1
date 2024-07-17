From: "bashfulrobot" <bashfulrobot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us support notice for wayland screensharing - no longer can screenshare.
Date: Wed, 17 Jul 2024 19:00:54 +0000
Message-ID: <322970.c2234036748@nixpkgs.nixlore.dev>
In-Reply-To: <322970@nixpkgs.nixlore.dev>
References: <322970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322970#issuecomment-2234036748
X-GitHub-Login: bashfulrobot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rebuilding as we speak with this as a test (but off to a meeting).

```
{ user-settings, pkgs, config, lib, ... }:
let cfg = config.apps.zoom-us;

in {
  options = {
    apps.zoom-us.enable = lib.mkOption {
      type = lib.types.bool;
      default = false;
      description = "Enable the zoom-us desktop.";
    };
  };

  config = lib.mkIf cfg.enable {
    environment.systemPackages = with pkgs;
      [
        zoom-us # video conferencing - broken currently
      ];

    systemd.tmpfiles.rules = [
      "L+ /usr/libexec/xdg-desktop-portal - - - - ${pkgs.xdg-desktop-portal}/libexec/xdg-desktop-portal"
    ];
    home-manager.users."${user-settings.user.username}" = {

      # force zoom to use wayland and portals
      home.file.".config/zoomus.conf".text = ''
        xwayland=false
      '';
    };
  };
}
```
