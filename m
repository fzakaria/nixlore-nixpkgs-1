From: "Tomas Drtina" <tdrtina-ext@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/postgresql: add `upgrade.*` options
Date: Wed, 17 Jul 2024 16:30:04 +0000
Message-ID: <327966.patch.f8e2d2207341@nixpkgs.nixlore.dev>
In-Reply-To: <327966@nixpkgs.nixlore.dev>
References: <327966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327966/commits/f8e2d2207341c7a50886b81e4458d98a06e878f4
X-GitHub-Login: tm-drtina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/databases/postgresql.nix | 168 +++++++++++++++++-
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/postgresql-upgrade.nix            | 141 +++++++++++++++
 pkgs/servers/sql/postgresql/generic.nix       |  10 +-
 4 files changed, 311 insertions(+), 9 deletions(-)
 create mode 100644 nixos/tests/postgresql-upgrade.nix

diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
index 8a9d8c210b34..7f1cccc58956 100644
--- a/nixos/modules/services/databases/postgresql.nix
+++ b/nixos/modules/services/databases/postgresql.nix
@@ -59,6 +59,31 @@ let
 
   groupAccessAvailable = versionAtLeast postgresql.version "11.0";
 
+  upgradeScript = let
+    args = {
+      old-bindir = "${cfg.databaseDir}/current/nix-postgresql-bin";
+      old-datadir = "${cfg.databaseDir}/current";
+      new-datadir = cfg.dataDir;
+    };
+  in pkgs.writeShellApplication {
+    name = "upgrade.sh";
+    text = ''
+      if ! [[ -e "${cfg.databaseDir}/current" ]]; then
+        echo "No old data found, assuming fresh deployment"
+        exit 0
+      fi
+
+      if [[ "$(cat "${cfg.databaseDir}/current/PG_VERSION")" == "${postgresql.psqlSchema}" ]]; then
+        echo "Previous major version matches the current one. No upgrade necessary"
+        exit 0
+      fi
+
+      pushd "${cfg.dataDir}"
+      ${postgresql}/bin/pg_upgrade ${lib.cli.toGNUCommandLineShell { } args} ${lib.escapeShellArgs cfg.upgrade.extraArgs}
+      touch .post_upgrade
+    '';
+  };
+
 in
 
 {
@@ -89,9 +114,18 @@ in
         description = "Check the syntax of the configuration file at compile time";
       };
 
+      databaseDir = mkOption {
+        type = types.path;
+        description = ''
+          Version-independent location of the database data directories.
+          Unlike `dataDir`, this value must not contain the postgresql version.
+        '';
+        default = "/var/lib/postgresql";
+      };
+
       dataDir = mkOption {
         type = types.path;
-        defaultText = literalExpression ''"/var/lib/postgresql/''${config.services.postgresql.package.psqlSchema}"'';
+        defaultText = literalExpression ''"''${config.services.postgresql.databaseDir}/''${config.services.postgresql.package.psqlSchema}"'';
         example = "/var/lib/postgresql/15";
         description = ''
           The data directory for PostgreSQL. If left as the default value
@@ -451,7 +485,47 @@ in
           PostgreSQL superuser account to use for various operations. Internal since changing
           this value would lead to breakage while setting up databases.
         '';
+      };
+
+      upgrade = mkOption {
+        type = types.submodule {
+          options = {
+            enable = mkEnableOption "Major version automatic upgrades";
+
+            enablePreviousInstallationAutodetection = lib.mkOption {
+              type = types.bool;
+              description = ''
+                Adds an activation script that tries to detect dataDir and binDir from previous installation using systemctl Environment.
+                The activation script has no effect if "''${cfg.databaseDir}/current" symlink already exists.
+
+                If this option is disabled, you must ensure that the "''${cfg.databaseDir}/current" symlink already exists (e.g. by starting the database at least once without upgrading),
+                otherwise setting newer major release of postgresql will start with empty dataDir.
+                Not setting the option is ok for fresh deployments.
+              '';
+            };
+
+            runAnalyze = mkOption {
+              type = types.bool;
+              default = true;
+              description = ''
+                Whether to run `vacuumdb --all --analyze-in-stages` after an successful upgrade as pg_upgrade suggests.
+              '';
+            };
+
+            extraArgs = mkOption {
+              type = types.listOf types.str;
+              description = ''
+                Additional arguments passed to pg_upgrade.
+                See [pg_upgrade docs]<https://www.postgresql.org/docs/current/pgupgrade.html> for available options.
+              '';
+              default = [ ];
+              example = [ "--link" "--jobs=16" ];
+            };
+          };
         };
+        default = { };
+        description = "Settings related to automatically upgrading major versions";
+      };
     };
 
   };
@@ -460,8 +534,7 @@ in
   ###### implementation
 
   config = mkIf cfg.enable {
-
-    assertions = map ({ name, ensureDBOwnership, ... }: {
+    assertions = (map ({ name, ensureDBOwnership, ... }: {
       assertion = ensureDBOwnership -> elem name cfg.ensureDatabases;
       message = ''
         For each database user defined with `services.postgresql.ensureUsers` and
@@ -470,7 +543,28 @@ in
 
         Offender: ${name} has not been found among databases.
       '';
-    }) cfg.ensureUsers;
+    }) cfg.ensureUsers) ++ [
+      {
+        # Note: We don't really need to be versioned _under databaseDir_ can probably we could make this less strict.
+        # However, the requirement for versioned dataDir is necessary.
+        assertion = cfg.upgrade.enable -> cfg.dataDir == "${cfg.databaseDir}/${cfg.package.psqlSchema}";
+        message = ''
+          Automatic postgresql upgrades require dataDir to be versioned under databaseDir.
+
+          Example:
+          ```
+          databaseDir = "/var/lib/postgresql"
+          dataDir     = "/var/lib/postgresql/15"
+          ```
+
+          Current:
+          ```
+          databaseDir = "${cfg.databaseDir}"
+          dataDir     = "${cfg.dataDir}"
+          ```
+        '';
+      }
+    ];
 
     services.postgresql.settings =
       {
@@ -495,7 +589,9 @@ in
       # systems!
       mkDefault (if cfg.enableJIT then base.withJIT else base);
 
-    services.postgresql.dataDir = mkDefault "/var/lib/postgresql/${cfg.package.psqlSchema}";
+    services.postgresql.dataDir = mkDefault "${cfg.databaseDir}/${cfg.package.psqlSchema}";
+
+    services.postgresql.upgrade.enablePreviousInstallationAutodetection = lib.mkDefault (!lib.versionAtLeast config.system.stateVersion "24.11");
 
     services.postgresql.authentication = mkMerge [
       (mkBefore "# Generated file; do not edit!")
@@ -546,8 +642,12 @@ in
               # Initialise the database.
               initdb -U ${cfg.superUser} ${concatStringsSep " " cfg.initdbArgs}
 
-              # See postStart!
-              touch "${cfg.dataDir}/.first_startup"
+              ${optionalString cfg.upgrade.enable (lib.getExe upgradeScript)}
+
+              if ! test -e "${cfg.dataDir}/.post_upgrade"; then
+                # See postStart!
+                touch "${cfg.dataDir}/.first_startup"
+              fi
             fi
 
             ln -sfn "${configFile}/postgresql.conf" "${cfg.dataDir}/postgresql.conf"
@@ -555,6 +655,11 @@ in
               ln -sfn "${pkgs.writeText "recovery.conf" cfg.recoveryConfig}" \
                 "${cfg.dataDir}/recovery.conf"
             ''}
+
+            ln -sfn "${postgresql}/bin" "${cfg.dataDir}/nix-postgresql-bin"
+            if [[ -d "${cfg.databaseDir}" ]]; then
+              ln -sfn "${cfg.dataDir}" "${cfg.databaseDir}/current"
+            fi
           '';
 
         # Wait for PostgreSQL to be ready to accept connections.
@@ -573,6 +678,13 @@ in
               ''}
               rm -f "${cfg.dataDir}/.first_startup"
             fi
+          '' + optionalString cfg.upgrade.enable ''
+            if test -e "${cfg.dataDir}/.post_upgrade"; then
+              ${optionalString cfg.upgrade.runAnalyze ''
+                vacuumdb --port=${toString cfg.settings.port} --all --analyze-in-stages
+              ''}
+              rm -f "${cfg.dataDir}/.post_upgrade"
+            fi
           '' + optionalString (cfg.ensureDatabases != []) ''
             ${concatMapStrings (database: ''
               $PSQL -tAc "SELECT 1 FROM pg_database WHERE datname = '${database}'" | grep -q 1 || $PSQL -tAc 'CREATE DATABASE "${database}"'
@@ -631,6 +743,48 @@ in
         unitConfig.RequiresMountsFor = "${cfg.dataDir}";
       };
 
+      system.activationScripts.detect-previous-postgresql-installation = lib.mkIf (cfg.upgrade.enable && cfg.upgrade.enablePreviousInstallationAutodetection) {
+        deps = [ "etc" ];
+        text = ''
+          previousPgDetect() {
+            echo "Trying to detect prevoius PostgreSQL installation, because 'current' symlink does not exist in 'config.services.postgresql.databaseDir'."
+
+            if [[ ! -x /run/current-system/sw/bin/systemctl ]]; then
+              echo "systemctl binary is missing or is not executable. This is ok on fresh deployments. Not running previous PostgreSQL installation detection."
+              return
+            fi
+
+            prev_postgresql_env="$(/run/current-system/sw/bin/systemctl show postgresql.service --property=Environment --value || true)"
+            if [[ -z "$prev_postgresql_env" ]]; then
+              echo "Cannot load old PostgreSQL Environment from systemctl."
+              return
+            fi
+            old_data_dir="$(export $prev_postgresql_env; echo "''${PGDATA:-}")"
+            if [[ -z "$old_data_dir" ]]; then
+              echo "Cannot detect old PostgreSQL data dir!"
+              return
+            fi
+            old_bin=$(export $prev_postgresql_env; command -v postgres)
+            if [[ -z "$old_bin" ]]; then
+              echo "Cannot detect old PostgreSQL binary!"
+              return
+            fi
+            old_bin_dir=$(dirname "$old_bin")
+
+            echo "Detected old PostgreSQL installation!"
+            echo "Setting old dataDir to '$old_data_dir'"
+            echo "Setting old binDir to '$old_bin_dir'"
+
+            ln -sn "$old_data_dir" "${cfg.databaseDir}/current"
+            ln -sn "$old_bin_dir" "${cfg.databaseDir}/current/nix-postgresql-bin"
+          }
+
+          if [[ ! -e "${cfg.databaseDir}/current" ]]; then
+            previousPgDetect
+          fi
+        '';
+      };
+
   };
 
   meta.doc = ./postgresql.md;
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index ef4fbce0c331..1e116c3d0469 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -774,6 +774,7 @@ in {
   apache_datasketches = handleTest ./apache_datasketches.nix {};
   postgresql = handleTest ./postgresql.nix {};
   postgresql-jit = handleTest ./postgresql-jit.nix {};
+  postgresql-upgrade = handleTest ./postgresql-upgrade.nix {};
   postgresql-wal-receiver = handleTest ./postgresql-wal-receiver.nix {};
   postgresql-tls-client-cert = handleTest ./postgresql-tls-client-cert.nix {};
   powerdns = handleTest ./powerdns.nix {};
diff --git a/nixos/tests/postgresql-upgrade.nix b/nixos/tests/postgresql-upgrade.nix
new file mode 100644
index 000000000000..be205b69c7f0
--- /dev/null
+++ b/nixos/tests/postgresql-upgrade.nix
@@ -0,0 +1,141 @@
+{ system ? builtins.currentSystem
+, config ? { }
+, pkgs ? import ../.. { inherit system config; }
+, package ? null
+,
+}:
+
+with import ../lib/testing-python.nix { inherit system pkgs; };
+
+let
+  lib = pkgs.lib;
+
+  insertData = pkgs.writeShellApplication {
+    name = "insert-data";
+    runtimeInputs = [ pkgs.gnugrep ];
+    text = ''
+      run_sql() {
+        su -c 'psql testdb -At -v ON_ERROR_STOP=1' postgres
+      }
+
+      run_sql <<- 'QUERY'
+        CREATE TABLE books (
+          title   text,
+          author  text,
+          year    int
+        );
+
+        INSERT INTO books (title, author, year) VALUES
+        ('Do Androids Dream Of Electric Sheep?', 'Philip K. Dick', 1968),
+        ('Neuromancer', 'William Gibson', 1984),
+        ('Cryptonomicon', 'Neal Stephenson', 1999),
+        ('Accelerando', 'Charles Stross', 2005);
+      QUERY
+    '';
+  };
+
+  verifyData = pkgs.writeShellApplication {
+    name = "verify-data";
+    runtimeInputs = [ pkgs.gnugrep ];
+    text = ''
+      run_sql() {
+        su -c 'psql testdb -At -v ON_ERROR_STOP=1' postgres
+      }
+
+      die() {
+        echo "$1" >&2 && exit 1
+      }
+
+      run_sql <<- 'QUERY' | grep 't' || die 'No author found 1'
+        SELECT exists(SELECT * FROM books WHERE author = 'Philip K. Dick');
+      QUERY
+
+      run_sql <<- 'QUERY' | grep 't' || die 'No title found'
+        SELECT exists(SELECT * FROM books WHERE title = 'Neuromancer');
+      QUERY
+
+      run_sql <<- 'QUERY' | grep 't' || die 'No year found'
+        SELECT exists(SELECT * FROM books WHERE year = 1999);
+      QUERY
+
+      run_sql <<- 'QUERY' | grep 't' || die 'No author found 2'
+        SELECT exists(SELECT * FROM books WHERE author = 'Charles Stross');
+      QUERY
+    '';
+  };
+
+  makePostgresqUpgradeTest = { pkgFrom, pkgTo }:
+    makeTest {
+      name = "postgresql-upgrade-${pkgFrom.psqlSchema}-${pkgTo.psqlSchema}";
+      meta.maintainers = with lib.maintainers; [ tm-drtina ];
+
+      nodes.machine = { ... }: {
+        services.postgresql = {
+          enable = true;
+          package = pkgFrom;
+          ensureDatabases = [ "testdb" ];
+        };
+        specialisation = {
+          upgraded.configuration = {
+            services.postgresql = {
+              package = lib.mkForce pkgTo;
+              upgrade.enable = true;
+            };
+          };
+          upgraded-autodetect.configuration = {
+            services.postgresql = {
+              package = lib.mkForce pkgTo;
+              upgrade.enable = true;
+              # This simulates upgrade from older stateVersion
+              upgrade.enablePreviousInstallationAutodetection = true;
+            };
+          };
+        };
+      };
+
+      testScript = { nodes, ... }:
+        let
+          machine = nodes.machine.system.build.toplevel;
+          databaseDir = nodes.machine.services.postgresql.databaseDir;
+          oldDataDir = nodes.machine.services.postgresql.dataDir;
+          newDataDir = nodes.machine.specialisation.upgraded.configuration.services.postgresql.dataDir;
+        in
+        ''
+          machine.wait_for_unit("postgresql")
+          machine.succeed("${lib.getExe insertData}")
+
+          with subtest("Upgrade while having symlink to previous dataDir"):
+            machine.succeed("${machine}/specialisation/upgraded/bin/switch-to-configuration test 2>&1")
+            machine.wait_for_unit("postgresql")
+            machine.succeed("${lib.getExe verifyData}")
+
+          with subtest("Reset back to old version"):
+            # This will reuse the old dataDir
+            machine.succeed("${machine}/bin/switch-to-configuration test 2>&1")
+            machine.wait_for_unit("postgresql")
+
+            # Now it should be safe to remove "new" dataDir
+            machine.succeed("rm -r '${newDataDir}'")
+
+          with subtest("Upgrade while *NOT* having symlink to previous dataDir"):
+            machine.succeed("rm '${databaseDir}/current' '${oldDataDir}/nix-postgresql-bin'")
+            machine.succeed("${machine}/specialisation/upgraded-autodetect/bin/switch-to-configuration test 2>&1")
+            machine.wait_for_unit("postgresql")
+            machine.succeed("${lib.getExe verifyData}")
+        '';
+    };
+
+  allPackages = map (pkg: pkgs.${pkg}) (builtins.attrNames (import ../../pkgs/servers/sql/postgresql pkgs));
+  olderPackages = pkg: builtins.filter (p: lib.versionOlder p.version pkg.version) allPackages;
+
+  # Creates [{pkgOld: ..., pkgNew: ...}, ...]
+  versionMatrix = pkgs: builtins.concatMap (pkgTo: map (pkgFrom: { inherit pkgTo pkgFrom; }) (olderPackages pkgTo)) pkgs;
+  makeTests = targetPkgs: map makePostgresqUpgradeTest (versionMatrix targetPkgs);
+  asAttrs = tests: builtins.listToAttrs (map (test: { name = test.name; value = test; }) tests);
+in
+if package == null then
+  # all-tests.nix: Maps the generic function over all attributes of PostgreSQL packages
+  asAttrs (makeTests allPackages)
+else
+  # Called directly from <package>.tests
+  asAttrs (makeTests [ package ])
diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
index 9104396a3f8c..ca5dd2603525 100644
--- a/pkgs/servers/sql/postgresql/generic.nix
+++ b/pkgs/servers/sql/postgresql/generic.nix
@@ -238,13 +238,19 @@ let
           package = this;
         };
         pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-      } // lib.optionalAttrs jitSupport {
+      } // (lib.optionalAttrs jitSupport {
         postgresql-jit = import ../../../../nixos/tests/postgresql-jit.nix {
           inherit (stdenv) system;
           pkgs = self;
           package = this;
         };
-      };
+      }) // (
+        import ../../../../nixos/tests/postgresql-upgrade.nix {
+          inherit (stdenv) system;
+          pkgs = self;
+          package = this;
+        }
+      );
     };
 
     meta = with lib; {
