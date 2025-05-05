From: "bn-c" <bn-c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module Request: nixos/modules/services/networking/cloudflared-managed.nix
Date: Mon, 05 May 2025 07:37:31 +0000
Message-ID: <404270.c2850155372@nixpkgs.nixlore.dev>
In-Reply-To: <404270@nixpkgs.nixlore.dev>
References: <404270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404270#issuecomment-2850155372
X-GitHub-Login: bn-c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Below is what I'm currently experimenting with

```nix
{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.services.cloudflared2;
in
{
  options.services.cloudflared2 = {
    enable = lib.mkEnableOption "Cloudflare Tunnel client daemon (formerly Argo Tunnel)";

    user = lib.mkOption {
      type = lib.types.str;
      default = "cloudflared2";
      description = "User account under which cloudflared2 runs.";
    };

    group = lib.mkOption {
      type = lib.types.str;
      default = "cloudflared2";
      description = "Group under which cloudflared2 runs.";
    };

    package = lib.mkPackageOption pkgs "cloudflared" { };

    tunnels = lib.mkOption {
      description = ''
        Cloudflare dashboard-managed tunnel service.
        This module currently supports starting tunnels using the ``--token`` flag.
      '';
      type = lib.types.attrsOf (
        lib.types.submodule (
          { name, ... }:
          {
            options = {
              token = lib.mkOption {
                type = lib.types.str;
                description = "The Cloudflare Tunnel token.";
              };
            };
          }
        )
      );
      default = { };
    };
  };

  config = lib.mkIf cfg.enable {
    systemd.services = lib.mapAttrs' (
      name: tunnel:
      lib.nameValuePair "cloudflared2-tunnel-${name}" ({
        description = "Cloudflare tunnel '${name}'";
        after = [ "network.target" "network-online.target" ];
        wants = [ "network.target" "network-online.target" ];
        wantedBy = [ "multi-user.target" ];
        serviceConfig = {
          User = cfg.user;
          Group = cfg.group;
          ExecStart = "${lib.getExe cfg.package} tunnel --no-autoupdate run --token ${lib.escapeShellArg tunnel.token} ${lib.escapeShellArg name}";
          Restart = "on-failure";
        };
      })
    ) config.services.cloudflared2.tunnels;

    users.users = lib.mkIf (cfg.user == "cloudflared2") {
      cloudflared2 = {
        group = cfg.group;
        isSystemUser = true;
        home = "/var/lib/cloudflared2";
        createHome = true;
      };
    };

    users.groups = lib.mkIf (cfg.group == "cloudflared2") {
      cloudflared2 = { };
    };
  };
}
```
