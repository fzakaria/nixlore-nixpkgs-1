From: "koppor" <koppor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: budgie should be independent of cinnamon
Date: Mon, 29 Jan 2024 08:27:52 +0000
Message-ID: <282584.c1914193162@nixpkgs.nixlore.dev>
In-Reply-To: <282584@nixpkgs.nixlore.dev>
References: <282584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282584#issuecomment-1914193162
X-GitHub-Login: koppor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For a noob, this is hard. From NixOS, I got the impression of "knobless installation".

Fixing one setting and re-iterating leads to following contents `configuration.nix`:

```nix
  services.xserver.displayManager.lightdm.greeters.slick.cursorTheme.package = pkgs.qogir-icon-theme;
  services.xserver.displayManager.lightdm.greeters.slick.iconTheme.package = pkgs.qogir-icon-theme;
  services.xserver.displayManager.lightdm.greeters.slick.theme.package = pkgs.qogir-theme;
  services.xserver.displayManager.lightdm.greeters.slick.theme.name = "Qogir";
  services.xserver.displayManager.lightdm.greeters.slick.iconTheme.name = "Qogir";
  services.xserver.displayManager.lightdm.greeters.slick.cursorTheme.name = "Qogir";
  environment.sessionVariables.NIX_GSETTINGS_OVERRIDES_DIR = "/nix/store/ynzry4q4ww1664z8293rqvbykfigznfy-cinnamon-gsettings-overrides/share/gsettings-schemas/nixos-gsettings-overrides/glib-2.0/schemas";
```

(Hints from https://github.com/NixOS/nixpkgs/issues/22652#issuecomment-294368621)

The last line leads to following error:

```
       error: The option `environment.sessionVariables.NIX_GSETTINGS_OVERRIDES_DIR' has conflicting definition values:
       - In `/nix/store/7kmpahrjavhld5igh2pr76pmclxnd404-source/configuration.nix': "/nix/store/ynzry4q4ww1664z8293rqvbykfigznfy-cinnamon-gsettings-overrides/share/gsettings-schemas/nixos-gsettings-overrides/glib-2.0/schemas"
       - In `/nix/store/5hwz775f3grzikafj1sbwx4lqkjwqswb-source/nixos/modules/services/x11/desktop-managers/budgie.nix': "/nix/store/z56ynnrns031m2aylzrb9vrn687zjjwx-budgie-gsettings-overrides/share/gsettings-schemas/nixos-gsettings-overrides/glib-2.0/schemas"
       Use `lib.mkForce value` or `lib.mkDefault value` to change the priority on any of these definitions.
```

IDK how to use `mkForce` or `mkDefault`.

Maybe, it is OK to have budgie and cinnamon conflicting...
