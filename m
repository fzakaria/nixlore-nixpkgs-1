From: "6543" <6543@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/services.mysql: fix wait for galera cluster sync to be done
Date: Sat, 15 Feb 2025 12:34:15 +0000
Message-ID: <381333.c2660900702@nixpkgs.nixlore.dev>
In-Reply-To: <381333@nixpkgs.nixlore.dev>
References: <381333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381333#issuecomment-2660900702
X-GitHub-Login: 6543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FliegendeWurst well as i want to upstream it anyway i can share the module to setup the cluster here ... you would need at least 3 nodes and then:
1. stop a node
2. change a bigger amount of data in the cluster
3. start the node again

But as that is trublesome you can just ask me to send you what you need ... e.g. i can share the generated systemd service before and after if thats desired or logs from my running setup ...

```nix
{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.myscope.mariadb;
in
{
  options.myscope.mariadb = {
    enable = lib.mkEnableOption "MariaDB Server";

    package = lib.mkOption {
      type = lib.types.package;
      description = "Which MariaDB version to use.";
      default = pkgs.mariadb_114;
    };

    initialDatabases = lib.mkOption {
      type = lib.types.listOf lib.types.str;
      description = "List all databases that have to exist.";
      default = [ "test" ];
    };

    ensureUserPermissions = lib.mkOption {
      type = lib.types.listOf (
        lib.types.submodule {
          options = {
            name = lib.mkOption {
              type = lib.types.str;
              description = "Name of the user";
            };
            grantDB = lib.mkOption {
              type = lib.types.str;
              description = "Database to grant all permissions on";
            };
          };
        }
      );
      description = "List of users and their database";
      default = [ ];
    };

    settings = lib.mkOption {
      type = lib.types.attrs;
      description = "Additional MariaDB settings";
      default = { };
    };

    galeraCluster = {
      enable = lib.mkEnableOption "Galera Cluster";

      name = lib.mkOption {
        type = lib.types.str;
        description = "Name of cluster";
        default = "cluster";
      };

      password = lib.mkOption {
        type = lib.types.str;
        description = "Password for cluster";
        default = "";
      };

      nodeName = lib.mkOption {
        type = lib.types.str;
        description = "Name of node in cluster";
        default = "node1";
      };

      nodeAddress = lib.mkOption {
        type = lib.types.str;
        description = "IP Address of node in cluster";
        default = "1.2.3.4";
      };

      nodeIPs = lib.mkOption {
        type = lib.types.listOf lib.types.str;
        description = "IPs of all nodes in cluster";
        default = [ ];
      };
    };
  };

  config = lib.mkIf cfg.enable {
    services.mysql = {
      enable = true;
      package = cfg.package;

      initialDatabases = map (name: { inherit name; }) cfg.initialDatabases;

      ensureUsers = map (user: {
        name = user.name;
        ensurePermissions = {
          "${user.grantDB}.*" = "ALL PRIVILEGES";
        };
      }) cfg.ensureUserPermissions;

      settings = lib.recursiveUpdate (
        {
          mysqld =
            {
              # Allow connections from any IP
              bind-address = "0.0.0.0";
            }
            # Ensure Only InnoDB is used as galera clusters can only work with them
            // lib.optionalAttrs cfg.galeraCluster.enable {
              enforce_storage_engine = "InnoDB";
            };
        }
        // lib.optionalAttrs cfg.galeraCluster.enable {
          # Galera specific settings
          galera = {
            wsrep_on = "ON";
            wsrep_retry_autocommit = "3";
            wsrep_provider = "${pkgs.mariadb-galera}/lib/galera/libgalera_smm.so";
            wsrep_cluster_name = cfg.galeraCluster.name;
            wsrep_cluster_address =
              "gcomm://${builtins.concatStringsSep "," cfg.galeraCluster.nodeIPs}"
              + lib.optionalString (
                cfg.galeraCluster.password != ""
              ) "?gmcast.seg=1:${cfg.galeraCluster.password}";
            wsrep_node_address = cfg.galeraCluster.nodeAddress;
            wsrep_node_name = "${cfg.galeraCluster.nodeName}";

            # SST method using rsync
            wsrep_sst_method = "rsync";
            wsrep_sst_auth = "check_repl:check_pass";

            default_storage_engine = "InnoDB";
            binlog_format = "ROW";
            innodb_autoinc_lock_mode = 2;
          };
        }
      ) cfg.settings;
    };

    # Open firewall ports for MySQL (and Galera)
    networking.firewall.allowedTCPPorts =
      [
        3306 # MySQL
      ]
      ++ lib.optionals cfg.galeraCluster.enable [
        4567 # Galera Cluster
        4568 # Galera IST
        4444 # SST
      ];
    networking.firewall.allowedUDPPorts = lib.optionals cfg.galeraCluster.enable [
      4567 # Galera Cluster
    ];

    # This extends the path variable for the mysql service,
    # so 'wsrep_sst_rsync' can actually be found and has access to all needed tools
    #
    # read: https://github.com/NixOS/nixpkgs/blob/nixos-24.05/nixos/tests/mysql/mariadb-galera.nix
    systemd.services.mysql.path = lib.optionals cfg.galeraCluster.enable (
      with pkgs;
      [
        cfg.package
        bash
        gawk
        gnutar
        gzip
        inetutils
        iproute2
        netcat
        procps
        pv
        rsync
        socat
        stunnel
        which
      ]
    );
  };
}
```
