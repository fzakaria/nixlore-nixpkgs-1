From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/pgbackrest: init module
Date: Mon, 05 May 2025 14:31:18 +0000
Message-ID: <404384.patch.d5ddb6116f49@nixpkgs.nixlore.dev>
In-Reply-To: <404384@nixpkgs.nixlore.dev>
References: <404384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404384/commits/d5ddb6116f492553e1bebbc614dd62034c4b1ca6
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2505.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/backup/pgbackrest.nix  | 353 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/pgbackrest/default.nix            |   4 +
 nixos/tests/pgbackrest/posix.nix              | 147 ++++++++
 pkgs/by-name/pg/pgbackrest/package.nix        |   3 +
 7 files changed, 511 insertions(+)
 create mode 100644 nixos/modules/services/backup/pgbackrest.nix
 create mode 100644 nixos/tests/pgbackrest/default.nix
 create mode 100644 nixos/tests/pgbackrest/posix.nix

diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index 71cf50a5f015..ebbd62adee7c 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -208,6 +208,8 @@
 
 - [GLPI-Agent](https://github.com/glpi-project/glpi-agent), GLPI Agent. Available as [services.glpiAgent](options.html#opt-services.glpiAgent.enable).
 
+- [pgBackRest](https://pgbackrest.org), a reliable backup and restore solution for PostgreSQL. Available as [services.pgbackrest](options.html#opt-services.pgbackrest.enable).
+
 - [Recyclarr](https://github.com/recyclarr/recyclarr) a TRaSH Guides synchronizer for Sonarr and Radarr. Available as [services.recyclarr](#opt-services.recyclarr.enable).
 
 - [Rebuilderd](https://github.com/kpcyrd/rebuilderd) an independent verification of binary packages - Reproducible Builds. Available as [services.rebuilderd](#opt-services.rebuilderd.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 7284ca5e39ac..b0078c57335c 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -440,6 +440,7 @@
   ./services/backup/duplicati.nix
   ./services/backup/duplicity.nix
   ./services/backup/mysql-backup.nix
+  ./services/backup/pgbackrest.nix
   ./services/backup/postgresql-backup.nix
   ./services/backup/postgresql-wal-receiver.nix
   ./services/backup/restic-rest-server.nix
diff --git a/nixos/modules/services/backup/pgbackrest.nix b/nixos/modules/services/backup/pgbackrest.nix
new file mode 100644
index 000000000000..da3c719c217a
--- /dev/null
+++ b/nixos/modules/services/backup/pgbackrest.nix
@@ -0,0 +1,353 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.pgbackrest;
+
+  settingsFormat = pkgs.formats.ini {
+    listsAsDuplicateKeys = true;
+  };
+
+  # pgBackRest "options"
+  settingsType =
+    with lib.types;
+    attrsOf (oneOf [
+      bool
+      ints.unsigned
+      str
+      (attrsOf str)
+      (listOf str)
+    ]);
+
+  # Applied to both repoNNN-* and pgNNN-* options in global and stanza sections.
+  flattenWithIndex =
+    attrs: prefix:
+    lib.concatMapAttrs (
+      name:
+      let
+        index = lib.lists.findFirstIndex (n: n == name) null (lib.attrNames attrs);
+        index1 = index + 1;
+      in
+      lib.mapAttrs' (option: lib.nameValuePair "${prefix}${toString index1}-${option}")
+    ) attrs;
+
+  # Remove nulls, turn attrsets into lists and bools into y/n
+  normalize =
+    x:
+    lib.pipe x [
+      (lib.filterAttrs (_: v: v != null))
+      (lib.mapAttrs (_: v: if lib.isAttrs v then lib.mapAttrsToList (n': v': "${n'}=${v'}") v else v))
+      (lib.mapAttrs (
+        _: v:
+        if v == true then
+          "y"
+        else if v == false then
+          "n"
+        else
+          v
+      ))
+    ];
+
+  fullConfig =
+    {
+      global = normalize (cfg.settings // flattenWithIndex cfg.repos "repo");
+    }
+    // lib.mapAttrs (
+      _: cfg': normalize (cfg'.settings // flattenWithIndex cfg'.instances "pg")
+    ) cfg.stanzas;
+
+  namedJobs = lib.listToAttrs (
+    lib.flatten (
+      lib.mapAttrsToList (
+        stanza:
+        { jobs, ... }:
+        lib.mapAttrsToList (
+          job: attrs: lib.nameValuePair "pgbackrest-${stanza}-${job}" (attrs // { inherit stanza job; })
+        ) jobs
+      ) cfg.stanzas
+    )
+  );
+in
+
+{
+  meta = {
+    maintainers = with lib.maintainers; [ wolfgangwalther ];
+  };
+
+  # TODO: Add enableServer option and corresponding pgBackRest TLS server service.
+  # TODO: Allow command-specific options
+  # TODO: Write wrapper around pgbackrest to turn --repo=<name> into --repo=<number>
+  # The following two are dependent on improvements upstream:
+  #   https://github.com/pgbackrest/pgbackrest/issues/2621
+  # TODO: Add support for more repository types
+  # TODO: Support passing encryption key safely
+  options.services.pgbackrest = {
+    enable = lib.mkEnableOption "pgBackRest";
+
+    repos = lib.mkOption {
+      type =
+        with lib.types;
+        attrsOf (
+          submodule (
+            { config, name, ... }:
+            let
+              setHostForType =
+                type:
+                if name == "localhost" then
+                  null
+                # "posix" is the default repo type, which uses the -host option.
+                else if config.type or "posix" != type then
+                  null
+                else
+                  name;
+            in
+            {
+              freeformType = settingsType;
+
+              options.host = lib.mkOption {
+                type = nullOr str;
+                default = setHostForType "posix";
+                defaultText = lib.literalExpression "name";
+                description = "Repository host when operating remotely";
+              };
+            }
+          )
+        );
+      default = { };
+      description = ''
+        An attribute set of repositories as described in:
+        <https://pgbackrest.org/configuration.html#section-repository>
+
+        Each repository defaults to set `repo-host` to the attribute's name.
+        The special value "localhost" will unset `repo-host`.
+
+        ::: {.note}
+        The prefix `repoNNN-` is added automatically.
+        Example: Use `path` instead of `repo1-path`.
+        :::
+      '';
+      example = lib.literalExpression ''
+        {
+          localhost.path = "/var/lib/backup";
+          "backup.example.com".host-type = "tls";
+        }
+      '';
+    };
+
+    stanzas = lib.mkOption {
+      type =
+        with lib.types;
+        attrsOf (submodule {
+          options = {
+            jobs = lib.mkOption {
+              type = lib.types.attrsOf (
+                lib.types.submodule {
+                  options.schedule = lib.mkOption {
+                    type = lib.types.str;
+                    description = ''
+                      When or how often the backup should run.
+                      Must be in the format described in {manpage}`systemd.time(7)`.
+                    '';
+                  };
+
+                  options.type = lib.mkOption {
+                    type = lib.types.str;
+                    description = ''
+                      Backup type as described in:
+                      <https://pgbackrest.org/command.html#command-backup/category-command/option-type>
+                    '';
+                  };
+                }
+              );
+              default = { };
+              description = ''
+                Backups jobs to schedule for this stanza as described in:
+                <https://pgbackrest.org/user-guide.html#quickstart/schedule-backup>
+              '';
+              example = lib.literalExpression ''
+                {
+                  weekly = { schedule = "Sun, 6:30"; type = "full"; };
+                  daily = { schedule = "Mon..Sat, 6:30"; type = "diff"; };
+                }
+              '';
+            };
+
+            instances = lib.mkOption {
+              type =
+                with lib.types;
+                attrsOf (
+                  submodule (
+                    { name, ... }:
+                    {
+                      freeformType = settingsType;
+                      options.host = lib.mkOption {
+                        type = nullOr str;
+                        default = if name == "localhost" then null else name;
+                        defaultText = lib.literalExpression ''if name == "localhost" then null else name'';
+                        description = "PostgreSQL host for operating remotely.";
+                      };
+                    }
+                  )
+                );
+              default = { };
+              description = ''
+                An attribute set of database instances as described in:
+                <https://pgbackrest.org/configuration.html#section-stanza>
+
+                Each instance defaults to set `pg-host` to the attribute's name.
+                The special value "localhost" will unset `pg-host`.
+
+                ::: {.note}
+                The prefix `pgNNN-` is added automatically.
+                Example: Use `user` instead of `pg1-user`.
+                :::
+              '';
+              example = lib.literalExpression ''
+                {
+                  localhost.database = "app";
+                  "postgres.example.com".port = "5433";
+                }
+              '';
+            };
+
+            settings = lib.mkOption {
+              type = settingsType;
+              default = { };
+              description = ''
+                An attribute set of options as described in:
+                <https://pgbackrest.org/configuration.html>
+
+                All options can be used.
+                Repository options should be set via [`repos`](#opt-services.pgbackrest.repos) instead.
+                Stanza options should be set via [`instances`](#opt-services.pgbackrest.stanzas._name_.instances) instead.
+              '';
+              example = lib.literalExpression ''
+                {
+                  process-max = 2;
+                }
+              '';
+            };
+          };
+        });
+      default = { };
+      description = ''
+        An attribute set of stanzas as described in:
+        <https://pgbackrest.org/user-guide.html#quickstart/configure-stanza>
+      '';
+    };
+
+    settings = lib.mkOption {
+      type = settingsType;
+      default = { };
+      description = ''
+        An attribute set of options as described in:
+        <https://pgbackrest.org/configuration.html>
+
+        All globally available options, i.e. all except stanza options, can be used.
+        Repository options should be set via [`repos`](#opt-services.pgbackrest.repos) instead.
+      '';
+      example = lib.literalExpression ''
+        {
+          process-max = 2;
+        }
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable (
+    lib.mkMerge [
+      {
+        services.pgbackrest.settings = {
+          log-level-console = lib.mkDefault "info";
+          log-level-file = lib.mkDefault "off";
+          cmd-ssh = lib.getExe pkgs.openssh;
+        };
+
+        environment.systemPackages = [ pkgs.pgbackrest ];
+        environment.etc."pgbackrest/pgbackrest.conf".source =
+          settingsFormat.generate "pgbackrest.conf" fullConfig;
+
+        users.users.pgbackrest = {
+          name = "pgbackrest";
+          group = "pgbackrest";
+          description = "pgBackRest service user";
+          isSystemUser = true;
+          useDefaultShell = true;
+          createHome = true;
+          home = cfg.repos.localhost.path or "/var/lib/pgbackrest";
+        };
+        users.groups.pgbackrest = { };
+
+        systemd.services = lib.mapAttrs (
+          _:
+          {
+            stanza,
+            job,
+            type,
+            ...
+          }:
+          {
+            description = "pgBackRest job ${job} for stanza ${stanza}";
+
+            serviceConfig = {
+              User = "pgbackrest";
+              Group = "pgbackrest";
+              Type = "oneshot";
+              # stanza-create is idempotent, so safe to always run
+              ExecStartPre = "${lib.getExe pkgs.pgbackrest} --stanza='${stanza}' stanza-create";
+              ExecStart = "${lib.getExe pkgs.pgbackrest} --stanza='${stanza}' backup --type='${type}'";
+            };
+          }
+        ) namedJobs;
+
+        systemd.timers = lib.mapAttrs (
+          name:
+          {
+            stanza,
+            job,
+            schedule,
+            ...
+          }:
+          {
+            description = "pgBackRest job ${job} for stanza ${stanza}";
+            wantedBy = [ "timers.target" ];
+            after = [ "network-online.target" ];
+            wants = [ "network-online.target" ];
+            timerConfig = {
+              OnCalendar = schedule;
+              Persistent = true;
+              Unit = "${name}.service";
+            };
+          }
+        ) namedJobs;
+      }
+
+      # The default stanza is set up for the local postgresql instance.
+      # It does not backup automatically, the systemd timer still needs to be set.
+      (lib.mkIf config.services.postgresql.enable {
+        services.pgbackrest.stanzas.default = {
+          settings.cmd = lib.getExe pkgs.pgbackrest;
+          instances.localhost = {
+            path = config.services.postgresql.dataDir;
+            user = "postgres";
+          };
+        };
+        services.postgresql.identMap = ''
+          postgres pgbackrest postgres
+        '';
+        services.postgresql.initdbArgs = [ "--allow-group-access" ];
+        users.users.pgbackrest.extraGroups = [ "postgres" ];
+
+        services.postgresql.settings = {
+          archive_command = ''${lib.getExe pkgs.pgbackrest} --stanza=default archive-push "%p"'';
+          archive_mode = lib.mkDefault "on";
+        };
+        users.groups.pgbackrest.members = [ "postgres" ];
+      })
+    ]
+  );
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index f0e816446511..50fb8a3119be 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1025,6 +1025,7 @@ in
   peertube = handleTestOn [ "x86_64-linux" ] ./web-apps/peertube.nix { };
   peroxide = handleTest ./peroxide.nix { };
   pgadmin4 = runTest ./pgadmin4.nix;
+  pgbackrest = import ./pgbackrest { inherit runTest; };
   pgbouncer = handleTest ./pgbouncer.nix { };
   pghero = runTest ./pghero.nix;
   pgweb = runTest ./pgweb.nix;
diff --git a/nixos/tests/pgbackrest/default.nix b/nixos/tests/pgbackrest/default.nix
new file mode 100644
index 000000000000..72cfd6eb4b51
--- /dev/null
+++ b/nixos/tests/pgbackrest/default.nix
@@ -0,0 +1,4 @@
+{ runTest }:
+{
+  posix = runTest ./posix.nix;
+}
diff --git a/nixos/tests/pgbackrest/posix.nix b/nixos/tests/pgbackrest/posix.nix
new file mode 100644
index 000000000000..d5bfaa6d310c
--- /dev/null
+++ b/nixos/tests/pgbackrest/posix.nix
@@ -0,0 +1,147 @@
+{ lib, pkgs, ... }:
+let
+  inherit (import ../ssh-keys.nix pkgs) snakeOilPrivateKey snakeOilPublicKey;
+  backupPath = "/var/lib/pgbackrest";
+in
+{
+  name = "pgbackrest-posix";
+
+  meta = {
+    maintainers = with lib.maintainers; [ wolfgangwalther ];
+  };
+
+  nodes.primary =
+    {
+      pkgs,
+      ...
+    }:
+    {
+      services.openssh.enable = true;
+      users.users.postgres.openssh.authorizedKeys.keys = [
+        snakeOilPublicKey
+      ];
+
+      services.postgresql = {
+        enable = true;
+        initialScript = pkgs.writeText "init.sql" ''
+          CREATE TABLE t(c text);
+          INSERT INTO t VALUES ('hello world');
+        '';
+      };
+
+      services.pgbackrest = {
+        enable = true;
+        repos.backup = {
+          type = "posix";
+          path = backupPath;
+          host-user = "pgbackrest";
+        };
+      };
+    };
+
+  nodes.backup =
+    {
+      nodes,
+      ...
+    }:
+    {
+      services.openssh.enable = true;
+      users.users.pgbackrest.openssh.authorizedKeys.keys = [
+        snakeOilPublicKey
+      ];
+
+      services.pgbackrest = {
+        enable = true;
+        repos.localhost.path = backupPath;
+
+        stanzas.default = {
+          jobs.future = {
+            schedule = "3000-01-01";
+            type = "full";
+          };
+          instances.primary = {
+            path = nodes.primary.services.postgresql.dataDir;
+            user = "postgres";
+          };
+        };
+
+        # Examples from https://pgbackrest.org/configuration.html#introduction
+        # Not used for the test, except for dumping the config.
+        stanzas.config-format.settings = {
+          start-fast = true;
+          compress-level = 3;
+          buffer-size = "2MiB";
+          db-timeout = 600;
+          db-exclude = [
+            "db1"
+            "db2"
+            "db5"
+          ];
+          tablespace-map = {
+            ts_01 = "/db/ts_01";
+            ts_02 = "/db/ts_02";
+          };
+        };
+      };
+    };
+
+  testScript =
+    { nodes, ... }:
+    ''
+      start_all()
+
+      primary.wait_for_unit("multi-user.target")
+      backup.wait_for_unit("multi-user.target")
+
+      with subtest("config file is written correctly"):
+        from textwrap import dedent
+        have = backup.succeed("cat /etc/pgbackrest/pgbackrest.conf")
+        want = dedent("""\
+          [config-format]
+          buffer-size=2MiB
+          compress-level=3
+          db-exclude=db1
+          db-exclude=db2
+          db-exclude=db5
+          db-timeout=600
+          start-fast=y
+          tablespace-map=ts_01=/db/ts_01
+          tablespace-map=ts_02=/db/ts_02
+        """)
+        assert want in have, repr((want, have))
+
+      primary.log(primary.succeed("""
+        HOME="${nodes.primary.services.postgresql.dataDir}"
+        mkdir -m 700 -p ~/.ssh
+        cat ${snakeOilPrivateKey} > ~/.ssh/id_ecdsa
+        chmod 400 ~/.ssh/id_ecdsa
+        ssh-keyscan backup >> ~/.ssh/known_hosts
+        chown -R postgres:postgres ~/.ssh
+      """))
+
+      backup.log(backup.succeed("""
+        HOME="${backupPath}"
+        mkdir -m 700 -p ~/.ssh
+        cat ${snakeOilPrivateKey} > ~/.ssh/id_ecdsa
+        chmod 400 ~/.ssh/id_ecdsa
+        ssh-keyscan primary >> ~/.ssh/known_hosts
+        chown -R pgbackrest:pgbackrest ~
+      """))
+
+      with subtest("backup/restore works with remote instance/local repo (SSH)"):
+        backup.succeed("sudo -u pgbackrest pgbackrest --stanza=default stanza-create")
+        backup.succeed("sudo -u pgbackrest pgbackrest --stanza=default check")
+
+        backup.systemctl("start pgbackrest-default-future")
+
+        # corrupt cluster
+        primary.systemctl("stop postgresql")
+        primary.execute("rm ${nodes.primary.services.postgresql.dataDir}/global/pg_control")
+
+        primary.succeed("sudo -u postgres pgbackrest --stanza=default restore --delta")
+
+        primary.systemctl("start postgresql")
+        primary.wait_for_unit("postgresql.service")
+        assert "hello world" in primary.succeed("sudo -u postgres psql -c 'TABLE t;'")
+    '';
+}
diff --git a/pkgs/by-name/pg/pgbackrest/package.nix b/pkgs/by-name/pg/pgbackrest/package.nix
index da6634889d89..7f0d3be5d5e0 100644
--- a/pkgs/by-name/pg/pgbackrest/package.nix
+++ b/pkgs/by-name/pg/pgbackrest/package.nix
@@ -15,6 +15,7 @@
   stdenv,
   zlib,
   zstd,
+  nixosTests,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -49,6 +50,8 @@ stdenv.mkDerivation (finalAttrs: {
     zstd
   ];
 
+  passthru.tests = nixosTests.pgbackrest;
+
   meta = {
     description = "Reliable PostgreSQL backup & restore";
     homepage = "https://pgbackrest.org";
