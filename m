From: "edgar-vincent" <edgar-vincent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: squeezelite service cannot connect to Pulseaudio
Date: Thu, 20 Feb 2025 14:31:54 +0000
Message-ID: <271442.c2671674843@nixpkgs.nixlore.dev>
In-Reply-To: <271442@nixpkgs.nixlore.dev>
References: <271442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271442#issuecomment-2671674843
X-GitHub-Login: edgar-vincent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a *lot* of fiddling around, I ended up with this simple solution:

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
  grp = if cfg.pulseAudio then
    (if config.services.pulseaudio.systemWide then "pulse-access" else "pipewire")
  else "audio";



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
      after = [
        "network.target"
        "sound.target"
      ];
      description = "Software Squeezebox emulator";
      serviceConfig = {
        Environment = "XDG_CONFIG_HOME=${runtimeDir}";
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
This works with Pulseaudio, but not with Pipewire so far, so I'll carry on investigating.

Moreover, I'm wondering whether a system-wide Pulseaudio/Pipewire server is actually the safest route here, but I don't know much about these things. Does it come down to some kind of risk mitigation where either the sound server or the Systemd service user can do too much?

Edit: Even when Pipewire runs as a system service, [pipewire-pulse runs as a user service](https://github.com/NixOS/nixpkgs/blob/ce48a0912995379e8e45ef6a8c5e7ec9fc941d16/nixos/modules/services/desktops/pipewire/pipewire.nix#L382), so there doesn't seem to be a socket accessible by dynamic users.

I don't know much about systemd service hardening. I read a few articles on the subject, but I noticed there didn't seem to be any particular hardening for the Nixos MPD and Mopidy modules, for instance, so I'm not sure where to go with this.
