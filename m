From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/geoclue2: add compass and static sources
Date: Wed, 14 Aug 2024 04:17:12 +0000
Message-ID: <329654.c2287821674@nixpkgs.nixlore.dev>
In-Reply-To: <329654@nixpkgs.nixlore.dev>
References: <329654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329654#issuecomment-2287821674
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would be better to provide structured configuration of the static location. For example, this is what I use:

```nix
# geoclue2-static-source.nix
{ lib, config, ... }: let
  cfg = config.services.geoclue2.staticSource;

in {
  options = with lib; {
    services.geoclue2.staticSource.enable = mkEnableOption "Geoclue fixed location source";
    services.geoclue2.staticSource.location = mkOption {
      description = ''
        A fixed location, which will be stored in the text file
        {file}`/etc/geolocation`.

        The map projection and co-ordinate system are not specified,
        so assume they are whatever Geoclue is using.
      '';
      type = types.submodule {
        options.latitude = mkOption {
          type = types.float;
          default = config.location.latitude;
          defaultText = literalExpression "config.location.latitude";
          description = ''
            Latitude in decimal degrees.

            Positive values are north of the equator; negative values
            are south.
          '';
        };
        options.longitude = mkOption {
          type = types.float;
          default = config.location.longitude;
          defaultText = literalExpression "config.location.longitude";
          description = ''
            Longitude in decimal degrees.

            Positive values are north of the equator; negative values
            are south.
          '';
        };
        options.altitude = mkOption {
          type = types.number;
          description = ''
            Elevation of this location, in metres above sea level.
          '';
        };
        options.accuracyRadius = mkOption {
          type = types.numbers.nonnegative;
          description = ''
            Reported accuracy level, in metres. This value denotes
            a radius around the given location.
          '';
        };
        options.comment = mkOption {
          type = types.lines;
          description = ''
            A free-form textual description of this location.

            The value is only used as a comment in the configuration
            file -- it is not parsed by Geoclue.
          '';
          default = "Geoclue static-source configuration";
        };
      };
      example = {
        comment = ''
          Example location of a machine inside the torch of
          the Statue of Liberty.
        '';
        latitude = 40.6893129;
        longitude = -74.0445531;
        altitude = 96;
        accuracyRadius = 1.83;
      };
    };
  };

  config = lib.mkIf (config.services.geoclue2.enable && cfg.enable) {
    services.geoclue2 = {
      enableNmea = lib.mkDefault false;
      enable3G = lib.mkDefault false;
      enableCDMA = lib.mkDefault false;
      enableModemGPS = lib.mkDefault false;
      enableWifi = lib.mkDefault false;
    };

    environment.etc."geoclue/conf.d/static.conf".text = ''
      # Position is configured in /etc/geolocation
      [static-source]
      enable=true
    '';

    environment.etc.geolocation = {
      user = lib.mkDefault "geoclue";
      group = lib.mkDefault "geoclue";
      text = let
        header = lib.optionals (cfg.location.comment != "")
          (map (line: "# ${line}\n")
            (lib.splitString "\n" cfg.location.comment));
        attrLine = attr: let
          value = toString cfg.location.${attr};
          padding = lib.max 1 (20 - lib.stringLength value);
          pad = lib.strings.replicate padding " ";
          comment = "# ${attr}";
        in
          lib.concatStrings [ value pad comment "\n" ];
        data = map attrLine [
          "latitude"
          "longitude"
          "altitude"
          "accuracyRadius"
        ];
      in
        lib.concatStrings (header ++ data);
    };
  };
}
```
