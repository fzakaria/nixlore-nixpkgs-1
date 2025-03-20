From: "edgar-vincent" <edgar-vincent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: squeezelite service cannot connect to Pulseaudio
Date: Thu, 20 Mar 2025 12:40:34 +0000
Message-ID: <271442.c2740328077@nixpkgs.nixlore.dev>
In-Reply-To: <271442@nixpkgs.nixlore.dev>
References: <271442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271442#issuecomment-2740328077
X-GitHub-Login: edgar-vincent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I came up with this, which seems to work with ALSA, `pipewire-pulse` and `pulseaudio`:
```nix
{
  config,
  lib,
  pkgs,
  ...
}:

let
  inherit (lib)
    mkEnableOption
    mkIf
    mkOption
    optionalString
    types
    ;

  dataDir = "/var/lib/squeezelite";
  runtimeDir = "/run/squeezelite";

  cfg = config.services.squeezelite;
  pkg = if cfg.pulseAudio then pkgs.squeezelite-pulse else pkgs.squeezelite;
  bin = "${pkg}/bin/${pkg.pname}";
  grp =
    if cfg.pulseAudio then
      (if config.services.pulseaudio.systemWide then "pulse-access" else "pipewire")
    else
      "audio";
  deps =
    if cfg.pulseAudio then
      (
        if config.services.pulseaudio.systemWide then
          [ "pulseaudio.service" ]
        else
          [
            "pipewire.service"
            "pipewire-pulse.socket"
          ]
      )
    else
      [ "sound.target" ];

in
{

  ###### interface

  options.services.squeezelite = {
    enable = mkEnableOption "Squeezelite, a software Squeezebox emulator";

    pulseAudio = mkEnableOption "pulseaudio support";

    extraArguments = mkOption {
      default = "";
      type = types.str;
      description = ''
        Additional command line arguments to pass to Squeezelite.
      '';
    };
  };

  ###### implementation

  config = mkIf cfg.enable {
    assertions = [
      {
        assertion =
          !cfg.pulseAudio
          || (
            (config.services.pulseaudio.enable && config.services.pulseaudio.systemWide)
            || (
              config.services.pipewire.enable
              && config.services.pipewire.pulse.enable
              && config.services.pipewire.systemWide
            )
          );
        message = ''
                    `services.squeezelite.pulseAudio = true' requires a system-wide Pulseaudio server. Either:
                    - `services.pulseaudio.enable = true' and `services.pulseaudio.systemWide = true'
                    or
                    - `services.pipewire.enable = true', `services.pipewire.pulse.enable = true', and `services.pipewire.systemWide = true'
          should be set.
        '';
      }
    ];

    systemd.services.squeezelite = {
      wantedBy = [ "multi-user.target" ];
      after = [ "network.target" ] ++ deps;
      requires = [ "network.target" ] ++ deps;
      description = "Software Squeezebox emulator";
      serviceConfig = {
        Environment = "XDG_CONFIG_HOME=${dataDir} XDG_RUNTIME_DIR=${runtimeDir}";
        DynamicUser = true;
        ExecStart = "${bin} -N ${dataDir}/player-name ${cfg.extraArguments}";
        StateDirectory = builtins.baseNameOf dataDir;
        RuntimeDirectory = builtins.baseNameOf runtimeDir;
        Group = grp;
      };
    };
  };
}
```
