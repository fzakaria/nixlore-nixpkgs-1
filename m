From: "ASHGOLDOFFICIAL" <ASHGOLDOFFICIAL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firefox-gnome-theme: init at 131
Date: Mon, 27 May 2024 18:40:34 +0000
Message-ID: <314231.c2133926744@nixpkgs.nixlore.dev>
In-Reply-To: <314231@nixpkgs.nixlore.dev>
References: <314231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314231#issuecomment-2133926744
X-GitHub-Login: ASHGOLDOFFICIAL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, there's my work-in-progress home-manager module to simplify theme usage. I would like to add `preferences` option to set some theme-specific options in Firefox. Maybe some assertion to check if some needed preferences aren't enabled/disabled in some other place. I also in progress of testing use cases.
```nix
{ config, lib, pkgs, ... }:

let
  cfg = config.custom.firefox-gnome-theme;
  firefox-gnome-theme = pkgs.callPackage ../firefox-gnome-theme.nix {};
in {
  options.custom.firefox-gnome-theme = {
    enable = lib.mkEnableOption "a GNOME theme for Firefox";
    profiles = lib.mkOption {
      default = [];
      description = "List of profile names for which to apply the theme.";
      example = [ "default" ];
      type = with lib.types; listOf str;
    };
    theme = lib.mkOption {
      default = "default";
      description = "Set the colors used in the theme.";
      example = "maia";
      type = lib.types.enum [ "default" "maia" ];
    };
  };

  config = lib.mkIf cfg.enable {
    programs.firefox.profiles = builtins.listToAttrs (map (name: {
      name = name;
      value = let
        importColorchemes = theme:  lib.optionalString (theme != "default") ''
          @import "${firefox-gnome-theme}/theme/colors/light-${theme}.css";
          @import "${firefox-gnome-theme}/theme/colors/dark-${theme}.css";
        '';
      in {
        settings = {
          "toolkit.legacyUserProfileCustomizations.stylesheets" = true;
          "svg.context-properties.content.enabled" = true;
          "browser.theme.dark-private-windows" = lib.mkDefault false;
          "browser.uidensity" = lib.mkDefault 0;
          "widget.gtk.rounded-bottom-corners.enabled" = lib.mkDefault true;
        };

        userChrome = lib.mkBefore (''
          @import "${firefox-gnome-theme}/userChrome.css";
        '' + importColorchemes cfg.theme);

        userContent = lib.mkBefore (''
          @import "${firefox-gnome-theme}/userContent.css";
        '' + importColorchemes cfg.theme);
      };
    }) cfg.profiles);
  };
}
```
