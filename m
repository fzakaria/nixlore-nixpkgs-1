From: "beviu" <beviu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autologin: init at 1.0.0
Date: Sat, 20 Sep 2025 14:15:51 +0000
Message-ID: <340557.c3314997024@nixpkgs.nixlore.dev>
In-Reply-To: <340557@nixpkgs.nixlore.dev>
References: <340557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340557#issuecomment-3314997024
X-GitHub-Login: beviu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the delay. This NixOS module should work, but I'm not planning on maintaining it anymore:

```nix
{
  config,
  lib,
  pkgs,
  utils,
  ...
}:

let
  cfg = config.services.autologin;
  tty = "tty${builtins.toString cfg.vt}";
in
{
  options.services.autologin = {
    enable = lib.mkEnableOption "automatic login without a display manager";

    package = lib.mkPackageOption pkgs "autologin" { };

    user = lib.mkOption {
      type = lib.types.str;
      description = ''
        User to be used for the automatic login.
      '';
    };

    command = lib.mkOption {
      type = lib.types.listOf lib.types.str;
      description = ''
        Command to execute in the user session.
      '';
    };

    vt = lib.mkOption {
      type = lib.types.int;
      default = 1;
      description = ''
        The virtual console (tty) that autologin should use. This option also disables getty on that tty.
      '';
    };
  };

  config = lib.mkIf cfg.enable {
    assertions = [
      {
        assertion = !config.services.displayManager.enable;
        message = "services.autologin.enable conflicts with services.displayManager.enable";
      }
    ];

    systemd.services.autologin = {
      description = "Automatic login";

      after = [
        "systemd-user-sessions.service"
        "plymouth-quit-wait.service"
        "getty@${tty}.service"
      ];
      conflicts = [ "getty@${tty}.service" ];

      wantedBy = [ "graphical.target" ];

      serviceConfig = {
        Type = "simple";
        ExecStart = "${lib.getExe cfg.package} ${utils.escapeSystemdExecArg cfg.user} ${utils.escapeSystemdExecArgs cfg.command}";
        Restart = "always";
        RestartSec = "0";
        TTYPath = "/dev/${tty}";
      };

      restartIfChanged = false;

      aliases = [ "display-manager.service" ];
    };

    systemd.defaultUnit = "graphical.target";

    # This prevents nixos-rebuild from killing autologin by activating getty again.
    systemd.services."autovt@${tty}".enable = false;

    security.pam.services.autologin = {
      allowNullPassword = true;
      startSession = true;
    };
  };
}
```
