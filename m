From: "m-kuzmin" <m-kuzmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module Request: nixos/modules/services/networking/cloudflared-managed.nix
Date: Thu, 22 Jan 2026 00:57:05 +0000
Message-ID: <404270.c3781922329@nixpkgs.nixlore.dev>
In-Reply-To: <404270@nixpkgs.nixlore.dev>
References: <404270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404270#issuecomment-3781922329
X-GitHub-Login: m-kuzmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am glad that someone else has requested this. I have a couple of things I would like to add here.

First of all, we could make this a parametrized service since the only thing we need to supply is the token value. The value itself would live in a file that we could look up using the `%i` parameter. Secondly, we could enable the user to supply the token using systemd-creds.

Below is an example service I generated using ChatGPT. It works without any issues on a test domain, but may not be ideal for nixpkgs. Ideally, this would be integrated into the regular `services.cloudflared` option set.
```nix
{
  config,
  lib,
  pkgs,
  ...
}: let
  cfg = config.services.cloudflared-token;
in {
  options.services.cloudflared-token = {
    enable = lib.mkEnableOption "cloudflared token-based tunnels";

    package = lib.mkOption {
      type = lib.types.package;
      default = pkgs.cloudflared;
      description = "cloudflared package to use";
    };

    instances = lib.mkOption {
      type = lib.types.attrsOf (lib.types.submodule ({name, ...}: {
        options = {
          enable = lib.mkOption {
            type = lib.types.bool;
            default = true;
            description = "Whether to enable this cloudflared instance";
          };

          description = lib.mkOption {
            type = lib.types.str;
            default = "Cloudflare Tunnel (${name})";
            description = "systemd service description";
          };
        };
      }));

      default = {};
      description = ''
        Declarative cloudflared tunnel instances.

        Each attribute name corresponds to the systemd instance name:
        cloudflared-token@<name>.service
      '';
    };
  };

  config = lib.mkIf cfg.enable {
    systemd.services."cloudflared-token@" = {
      after = ["network-online.target"];
      wants = ["network-online.target"];

      serviceConfig = {
        Type = "simple";

        ExecStart = ''
          ${pkgs.findutils}/bin/xargs -a ''${CREDENTIALS_DIRECTORY}/token ${cfg.package}/bin/cloudflared tunnel run --token
        '';

        Restart = "on-failure";
        RestartSec = 5;

        LoadCredentialEncrypted = "token:/etc/credstore.encrypted/cloudflared-token.service/%i.token";
      };
    };

    systemd.targets.multi-user.wants = lib.mkMerge (
      lib.mapAttrsToList
      (
        name: inst:
          lib.mkIf inst.enable
          ["cloudflared-token@${name}.service"]
      )
      cfg.instances
    );
  };
}

```
