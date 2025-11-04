From: "6543" <6543@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: add option enabledApps
Date: Tue, 04 Nov 2025 12:43:28 +0000
Message-ID: <413422.c3485817631@nixpkgs.nixlore.dev>
In-Reply-To: <413422@nixpkgs.nixlore.dev>
References: <413422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413422#issuecomment-3485817631
X-GitHub-Login: 6543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for the mentorship :)

for those who want to do similar, i have my own module now defined:

```nix
{
  config,
  lib,
  pkgs,
  ...
}:
#
# This modules lets us enable/disable all nextcloud apps via nix.
#
let
  cfg = config.services.nextcloud;

  # Load the shipped.json from the Nextcloud package to get alwaysEnabled apps
  shippedJson = lib.importJSON "${cfg.finalPackage}/core/shipped.json";
  mandatoryApps = shippedJson.alwaysEnabled;
  builtinApps = shippedJson.shippedApps;

  nixProvidedApps = lib.unique (builtinApps ++ lib.attrNames cfg.extraApps);

  mustEnabledApps = lib.unique (
    mandatoryApps
    ++ cfg.enabledApps
    ++ lib.optionals (cfg.extraAppsEnable && cfg.extraApps != { }) (lib.attrNames cfg.extraApps)
  );

in
{
  options.services.nextcloud = {
    enabledApps = lib.mkOption {
      type = lib.types.nullOr (lib.types.listOf lib.types.str);
      default = null;
      example = [ ];
      description = ''
        If set will ensure only set apps are enabled, all other will be disabled.
        If `extraApps` is used and `extraAppsEnable` is true, extraApps are automatically included.
        Mandatory apps will always stay enabled, no need to add them.
      '';
    };
  };

  config = lib.mkIf (cfg.enable && cfg.enabledApps) (
    lib.mkMerge [
      lib.optionals
      cfg.appstoreEnable
      {
        warnings = [
          "`services.nextcloud.enabledApps` is used while `services.nextcloud.appstoreEnable` is true. Cannot statically check if all apps in enabledApps exist."
        ];
      }
      lib.optionals
      (!cfg.appstoreEnable)
      {
        assertions = [
          {
            assertion = lib.all (app: builtins.elem app nixProvidedApps) cfg.enabledApps;
            # items of cfg.enabledApps must be in  nixProvidedApps
            message = ''
              `services.nextcloud.enabledApps` contains apps not provided by either built-in apps or extraApps.
              Available apps: ${lib.concatStringsSep ", " nixProvidedApps}
              Enabled apps: ${lib.concatStringsSep ", " cfg.enabledApps}
              Missing apps: ${
                lib.concatStringsSep ", " (lib.filter (app: !(builtins.elem app nixProvidedApps)) cfg.enabledApps)
              }
            '';
          }
        ];
      }
      {

        systemd.services.nextcloud-setup.script = lib.mkAfter ''
          # Get list of currently enabled apps
          ENABLED_APPS=$($OCC_BIN app:list | ${lib.getExe pkgs.gnused} -n '/^Enabled:/,/^Disabled:/p' | ${lib.getExe pkgs.gnugrep} '^ *- ' | ${lib.getExe pkgs.gnused} 's/^ *- \([^:]*\):.*$/\1/' | tr '\n' ' ' | ${lib.getExe pkgs.gnused} 's/ $//')

          # Enable specified apps only if not already enabled
          for app in ${lib.concatStringsSep " " mustEnabledApps}; do
            if ! echo "$ENABLED_APPS" | ${lib.getExe pkgs.gnugrep} -q "\b$app\b"; then
              $OCC_BIN app:enable "$app" || { echo "Could not enable app $app"; exit 1; }
              ENABLED_APPS="$ENABLED_APPS $app"
            fi
          done

          # Disable apps that are enabled but not in our desired list
          for app in $ENABLED_APPS; do
            if ! echo "${lib.concatStringsSep " " mustEnabledApps}" | ${lib.getExe pkgs.gnugrep} -q "\b$app\b"; then
              $OCC_BIN app:disable "$app" || { echo "Could not disable app $app"; exit 1; }
            fi
          done
        '';
      }
    ]
  );
}

```

EDIT: #458456 got merged
