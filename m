From: "hauleth" <hauleth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stalwart-mail module needs a rewrite for version 0.7.0
Date: Fri, 19 Apr 2024 14:47:49 +0000
Message-ID: <303156.c2066739787@nixpkgs.nixlore.dev>
In-Reply-To: <303156@nixpkgs.nixlore.dev>
References: <303156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303156#issuecomment-2066739787
X-GitHub-Login: hauleth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

WIP module. I haven't tested it out yet. I will probably do so this evening:
```nix
{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib) mkOption mkEnableOption mkPackageOption types;
  cfg = config.services.stalwart;
  stalwart-0_7 = pkgs.stalwart-mail.overrideAttrs (old: {
      });
  spamfilter-toml = pkgs.stdenvNoCC.mkDerivation {
    pname = "stalwart-spamfilter.toml";
    inherit (stalwart-0_7) version src;

    dontBuild = true;

    installPhase = ''
    cp resources/config/spamfilter.toml $out
    '';
  };
  webadmin-zip = pkgs.stdenvNoCC.mkDerivation {
    pname = "stalwart-webadmin.zip";
    inherit (stalwart-0_7) version src;

    dontBuild = true;

    installPhase = ''
    cp resources/webadmin.zip $out
    '';
  };
  configFormat = pkgs.formats.toml { };
  configFile = configFormat.generate "stalwart-mail.toml" cfg.settings;

  listenerOpts = name: port: tls: {
    enable = mkOption {
      type = types.bool;
      default = true;
    };

    port = mkOption {
      type = types.port;
      default = port;
    };

    firewallOpen = mkOption {
      type = types.bool;
      default = true;
    };

    listenAddress = mkOption {
      type = types.string;
      default = "[::]";
    };

    tls = mkOption {
      type = types.bool;
      default = tls;
    };
  };
in {
  options.services.stalwart = {
    enable = mkEnableOption "Enables Stalwart service";

    package = mkPackageOption stalwart-0_7 "stalwart" {};

    dataDir = mkOption {
      type = types.str;
      default = "/var/lib/stalwart";
    };

    settings = mkOption {
      inherit (configFormat) type;
      default = { };
      description = ''
        Configuration options for the Stalwart email server.
        See <https://stalw.art/docs/category/configuration> for available options.

        By default, the module is configured to store everything locally.
      '';
    };

    hostname = mkOption {
      type = types.string;
      required = true;
    };

    smtp = listenerOpts "smtp" 25 false;

    submissions = listenerOpts "submissions" 465 true;
    imap = listenerOpts "imap" 993 true;
    jmap = listenerOpts "jmap" 443 true;
    sieve = listenerOpts "managesieve" 4190 false;

    spamfilter = mkOption {
      type = types.bool;
      default = true;
    };

    defaultStore = mkOption {
      type = types.submodule ({config, ...}: {
        options = {
          type = mkOption {
            type = types.enum [
              "rocksdb"
              "foundationdb"
              "postgresql"
              "mysql"
              "sqlite"
            ];
            default = "rocksdb";
          };

          settings = mkOption {
            type = types.attrsOf types.anything;
            default = {};
          };
        };

        config = {
          inherit (config) type;
        } // config.settings;
      });

      default = {
        type = lib.mkDefault "rocksdb";

        settings = lib.mkDefault {
          path = lib.mkDefault "${cfg.dataDir}/data";
        };
      };
    };

    accounts = let
      account = {
        name = mkOption {
          type = types.string;
          required = true;
        };

        class = mkOption {
          type = types.enum ["admin" "individual"];
          default = "individual";
        };

        email = mkOption {
          type = types.listOf types.string;
          required = true;
        };

        secret = mkOption {
          type = types.string;
          required = true;
        };
      };
    in mkOption {
      type = types.listOf (types.submodule account);
      default = [];
    };
  };

  config = lib.mkIf cfg.enable {
    # TODO: open firewall ports

    networking.firewall.allowedTCPPorts = lib.lists.flatten [
      (lib.lists.optional cfg.smtp.enable cfg.smtp.port)
      (lib.lists.optional cfg.smtp.enable cfg.smtp.port)
      (lib.lists.optional cfg.submissions.enable cfg.submissions.port)
      (lib.lists.optional cfg.imap.enable cfg.imap.port)
      (lib.lists.optional cfg.jmap.enable cfg.jmap.port)
      (lib.lists.optional cfg.managesieve.enable cfg.managesieve.port)
    ];

    services.stalwart.settings = {
      config.resource = {
        spam-filter = lib.mkIf cfg.spamfilter (lib.mkDefault "file://${spamfilter-toml}");
        webadmin = lib.mkDefault "file://${webadmin-zip}";
      };

      tracer.journal = {
        type = "journal";
        level = lib.mkDefault "info";
        ansi = false;
        enable = lib.mkDefault true;
      };

      lookup.default.hostname = cfg.hostname;

      resolver.public-suffix = lib.mkDefault [
        "file://${pkgs.publicsuffix-list}/share/publicsuffix/public_suffix_list.dat"
      ];

      server.listener = let
        mkListener = config: protocol: lib.mkIf config.enable ({
          inherit protocol;

          bind = ["${config.listenAddress}:${config.port}"];

          tls.implicit = config.tls;
        });
      in {
        smtp = mkListener cfg.smtp "smtp";
        submissions = mkListener cfg.submissions "smtp";
        imap = mkListener cfg.imap "imap";
        sieve = mkListener cfg.sieve "managesieve";
        jmap = mkListener cfg.smtp "http";
      };

      store.default = cfg.defaultStore;

      storage = {
        data = lib.mkDefault "default";
        fts = lib.mkDefault "default";
        blob = lib.mkDefault "default";
        lookup = lib.mkDefault "default";

        # TODO
        # directory = lib.mkDefault "default";
      };
    };

    systemd.services.stalwart = {
      wantedBy = [ "multi-user.target" ];
      after = [ "local-fs.target" "network.target" ];

      serviceConfig = {
        ExecStart =
          "${cfg.package}/bin/stalwart-mail --config=${configFile}";

        # Base from template resources/systemd/stalwart-mail.service
        Type = "simple";
        LimitNOFILE = 65536;
        KillMode = "process";
        KillSignal = "SIGINT";
        Restart = "on-failure";
        RestartSec = 5;
        StandardOutput = "journal";
        StandardError = "journal";
        SyslogIdentifier = "stalwart-mail";

        DynamicUser = true;
        User = "stalwart-mail";
        StateDirectory = "stalwart-mail";

        # Bind standard privileged ports
        AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];
        CapabilityBoundingSet = [ "CAP_NET_BIND_SERVICE" ];

        # Hardening
        DeviceAllow = [ "" ];
        LockPersonality = true;
        MemoryDenyWriteExecute = true;
        PrivateDevices = true;
        PrivateUsers = false;  # incompatible with CAP_NET_BIND_SERVICE
        ProcSubset = "pid";
        PrivateTmp = true;
        ProtectClock = true;
        ProtectControlGroups = true;
        ProtectHome = true;
        ProtectHostname = true;
        ProtectKernelLogs = true;
        ProtectKernelModules = true;
        ProtectKernelTunables = true;
        ProtectProc = "invisible";
        ProtectSystem = "strict";
        RestrictAddressFamilies = [ "AF_INET" "AF_INET6" "AF_UNIX" ];
        RestrictNamespaces = true;
        RestrictRealtime = true;
        RestrictSUIDSGID = true;
        SystemCallArchitectures = "native";
        SystemCallFilter = [ "@system-service" "~@privileged" ];
        UMask = "0077";
      };
    };

    # Make admin commands available in the shell
    environment.systemPackages = [ cfg.package ];
  };
}
```
