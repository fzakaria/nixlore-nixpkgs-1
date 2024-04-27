From: "mlaradji" <mlaradji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add taskwarrior3 and taskchampion-sync-server
Date: Sat, 27 Apr 2024 14:15:04 +0000
Message-ID: <303632.c2080758397@nixpkgs.nixlore.dev>
In-Reply-To: <303632@nixpkgs.nixlore.dev>
References: <303632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303632#issuecomment-2080758397
X-GitHub-Login: mlaradji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just out of curiosity, will there be a separate service module for this, or are there no plans? Either way, thanks for packaging!

Yes! I assume you mean `taskchampion-sync-server`. I have a service definition ready:
```nix
{
  config,
  pkgs,
  lib,
  ...
}: let
  inherit (lib) types;
  cfg = config.services.taskchampion-sync-server;
in {
  options.services.taskchampion-sync-server = {
    enable = lib.mkEnableOption "TaskChampion Sync Server for Taskwarrior 3";
    package = lib.mkPackageOption pkgs "taskchampion-sync-server" {};
    user = lib.mkOption {
      type = types.str;
      default = "taskchampion";
    };
    group = lib.mkOption {
      type = types.str;
      default = "taskchampion";
    };
    port = lib.mkOption {
      description = "Port on which to serve";
      type = types.port;
      default = 10222;
    };
    dataDir = lib.mkOption {
      description = "Directory in which to store data";
      type = types.path;
      default = "/var/lib/taskchampion-sync-server";
    };
    snapshot = {
      versions = lib.mkOption {
        description = "Target number of versions between snapshots";
        type = types.ints.positive;
        default = 100;
      };
      days = lib.mkOption {
        description = "Target number of days between snapshots";
        type = types.ints.positive;
        default = 14;
      };
    };
  };

  config = lib.mkIf cfg.enable {
      users.users.${cfg.user} = {
        isSystemUser = true;
        inherit (cfg) group;
      };
      users.groups.${cfg.group} = {};

      systemd.services."taskchampion-sync-server" = {
        wantedBy = ["multi-user.target"];
        after = ["network.target"];
        serviceConfig = {
          User = cfg.user;
          Group = cfg.group;
          DynamicUser = false;
          ExecStart = ''
            ${lib.getExe cfg.package} --port ${builtins.toString cfg.port} --data-dir ${cfg.dataDir} --snapshot-versions ${builtins.toString cfg.snapshot.versions} --snapshot-days ${builtins.toString cfg.snapshot.days}
          '';
        };
      };
    };
}

```

Now, I just need to figure out how to make a PR for a module.
