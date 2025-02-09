From: "aabccd021" <aabccd021@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/goaccess: init
Date: Sun, 09 Feb 2025 09:22:47 +0000
Message-ID: <380575.patch.3798b894d8f9@nixpkgs.nixlore.dev>
In-Reply-To: <380575@nixpkgs.nixlore.dev>
References: <380575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380575/commits/3798b894d8f99b29a2afb7181d2e38d1ef97e651
X-GitHub-Login: aabccd021
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |   6 +
 .../manual/release-notes/rl-2505.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/web-apps/goaccess.nix  | 167 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/goaccess.nix                      |  48 +++++
 pkgs/by-name/go/goaccess/package.nix          |   3 +
 7 files changed, 228 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/goaccess.nix
 create mode 100644 nixos/tests/goaccess.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b0baa641afee..4a82ced54349 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -344,6 +344,12 @@
     githubId = 241628;
     name = "Adam Russell";
   };
+  aabccd021 = {
+    email = "aabccd021@gmail.com";
+    github = "aabccd021";
+    githubId = 33031950;
+    name = "Muhamad Abdurahman";
+  };
   aacebedo = {
     email = "alexandre@acebedo.fr";
     github = "aacebedo";
diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index 8067b2aad670..4c94bc4fb1e0 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -153,6 +153,8 @@
 
 - [Recyclarr](https://github.com/recyclarr/recyclarr) a TRaSH Guides synchronizer for Sonarr and Radarr. Available as [services.recyclarr](#opt-services.recyclarr.enable).
 
+- [GoAccess](https://goaccess.io/), a real-time web log analyzer and interactive viewer that runs in a terminal in *nix systems. Available as [services.goaccess](#opt-services.goaccess.enable).
+
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
 ## Backward Incompatibilities {#sec-release-25.05-incompatibilities}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 6408c97d222f..3a98c5a1b9b6 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1494,6 +1494,7 @@
   ./services/web-apps/gotosocial.nix
   ./services/web-apps/grocy.nix
   ./services/web-apps/pixelfed.nix
+  ./services/web-apps/goaccess.nix
   ./services/web-apps/goatcounter.nix
   ./services/web-apps/guacamole-client.nix
   ./services/web-apps/guacamole-server.nix
diff --git a/nixos/modules/services/web-apps/goaccess.nix b/nixos/modules/services/web-apps/goaccess.nix
new file mode 100644
index 000000000000..435fd985dad8
--- /dev/null
+++ b/nixos/modules/services/web-apps/goaccess.nix
@@ -0,0 +1,167 @@
+{
+  lib,
+  pkgs,
+  config,
+  ...
+}:
+let
+  cfg = config.services.goaccess;
+
+  mapSiteCfg =
+    fn: lib.mkMerge (builtins.attrValues (builtins.mapAttrs (name: value: fn name value) cfg.sites));
+
+  siteOptions = {
+    options = {
+      port = lib.mkOption {
+        type = lib.types.port;
+        default = 7890;
+        description = "Port number for the GoAccess";
+      };
+
+      logFile = lib.mkOption {
+        type = lib.types.str;
+        description = "Path to the log file";
+        example = "/var/log/nginx/myapp-access.log";
+      };
+
+      wsHost = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
+        default = null;
+        description = ''
+          Hostname for the WebSocket connection.
+          You can use this hostname to access GoAccess via ssh tunneling.
+          For example, if you are ssh tunneling with `ssh -L 8080:127.0.0.1:80 -N user@remote`.
+          you need to set this option to `ws://127.0.0.1:8080`.
+        '';
+        example = "ws://127.0.0.1:8080";
+      };
+
+      configFile = lib.mkOption {
+        type = lib.types.nullOr lib.types.path;
+        default = null;
+        description = ''
+          Path to the GoAccess configuration file
+          See default configuration: https://github.com/allinurl/goaccess/blob/master/config/goaccess.conf
+        '';
+        example = "/etc/goaccess/goaccess.conf";
+      };
+    };
+  };
+
+in
+{
+
+  options.services.goaccess = {
+
+    enable = lib.mkEnableOption ''
+      GoAccess: Real-time web log analyzer and
+            interactive viewer that runs in a terminal in *nix systems'';
+
+    sites = lib.mkOption {
+      type = lib.types.attrsOf (lib.types.submodule siteOptions);
+      description = "GoAccess sites configurations";
+      default = { };
+      example = lib.literalExpression ''
+        {
+          myapp = {
+            port = 7890;
+            logFile = "/var/log/nginx/myapp-access.log";
+            wsHost = "ws://127.0.0.1:8080";
+            configFile = pkgs.writeText "goaccess.conf" \'\'
+              log-format COMBINED
+              real-time-html true
+              html-refresh 30
+              no-query-string true
+            \'\';
+          };
+        }
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+
+    users.users = mapSiteCfg (
+      siteName: siteCfg: {
+        "goaccess-${siteName}" = {
+          isSystemUser = true;
+          group = config.services.nginx.group;
+        };
+      }
+    );
+
+    systemd.services = mapSiteCfg (
+      siteName: siteCfg: {
+
+        "goaccess-${siteName}" = {
+          after = [ "network.target" ];
+          wantedBy = [ "multi-user.target" ];
+          serviceConfig = {
+            ExecStart =
+              ''
+                ${lib.getExe pkgs.goaccess} \
+                  --port=${builtins.toString siteCfg.port} \
+                  --output=/var/lib/goaccess-${siteName}/index.html \
+                  --log-file=${siteCfg.logFile} \
+              ''
+              + (lib.optionalString (
+                siteCfg.wsHost != null
+              ) " --ws-url=${siteCfg.wsHost}/goaccess/${siteName}/ws")
+              + (lib.optionalString (siteCfg.configFile != null) " --config-file=${siteCfg.configFile}");
+            Restart = "on-failure";
+            User = "goaccess-${siteName}";
+            StateDirectory = "goaccess-${siteName}";
+            WorkingDirectory = "/var/lib/goaccess-${siteName}";
+            NoNewPrivileges = true;
+            PrivateDevices = "yes";
+            PrivateTmp = true;
+            ProtectHome = "read-only";
+            ProtectKernelModules = "yes";
+            ProtectKernelTunables = "yes";
+            ProtectSystem = "strict";
+            ReadOnlyPaths = [ siteCfg.logFile ];
+            ReadWritePaths = [
+              "/proc/self"
+              "/var/lib/goaccess-${siteName}"
+            ];
+            SystemCallFilter = "~@clock @cpu-emulation @debug @keyring @memlock @module @mount @obsolete @privileged @reboot @resources @setuid @swap @raw-io";
+          };
+        };
+
+      }
+    );
+
+    services.nginx.virtualHosts."localhost" = mapSiteCfg (
+      siteName: siteCfg: {
+
+        locations."/goaccess/${siteName}/" = {
+          alias = "/var/lib/goaccess-${siteName}/";
+          extraConfig = ''
+            # Limit access to clients connecting from localhost
+            allow 127.0.0.1;
+            deny all;
+          '';
+        };
+
+        locations."/goaccess/${siteName}/ws" = {
+          proxyPass = "http://127.0.0.1:${builtins.toString siteCfg.port}";
+          extraConfig = ''
+            # Upgrade connection to WebSocket
+            proxy_http_version 1.1;
+            proxy_set_header Upgrade $http_upgrade;
+            proxy_set_header Connection $connection_upgrade;
+            proxy_buffering off;
+            proxy_read_timeout 7d;
+
+            # Limit access to clients connecting from localhost
+            allow 127.0.0.1;
+            deny all;
+          '';
+        };
+
+      }
+    );
+  };
+
+  meta.maintainers = with lib.maintainers; [ bhankas ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index cb7f599eb6ea..cc41f77e946d 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -396,6 +396,7 @@ in {
   gnome-xorg = handleTest ./gnome-xorg.nix {};
   gns3-server = handleTest ./gns3-server.nix {};
   gnupg = handleTest ./gnupg.nix {};
+  goaccess = handleTest ./goaccess.nix {};
   goatcounter = handleTest ./goatcounter.nix {};
   go-neb = handleTest ./go-neb.nix {};
   gobgpd = handleTest ./gobgpd.nix {};
diff --git a/nixos/tests/goaccess.nix b/nixos/tests/goaccess.nix
new file mode 100644
index 000000000000..01aecd46ae40
--- /dev/null
+++ b/nixos/tests/goaccess.nix
@@ -0,0 +1,48 @@
+import ./make-test-python.nix (
+  { lib, pkgs, ... }:
+
+  {
+    name = "goaccess";
+
+    meta.maintainers = with lib.maintainers; [ bhankas ];
+
+    nodes.machine =
+      { config, ... }:
+      {
+
+        services.nginx = {
+          enable = true;
+          virtualHosts."localhost".locations."/" = {
+            extraConfig = ''
+              access_log /var/log/nginx/myapp-access.log combined;
+            '';
+          };
+        };
+
+        services.goaccess = {
+          enable = true;
+          sites = {
+            myapp = {
+              port = 7890;
+              logFile = "/var/log/nginx/myapp-access.log";
+              configFile = pkgs.writeText "goaccess.conf" ''
+                log-format COMBINED
+              '';
+            };
+          };
+        };
+      };
+
+    testScript = ''
+      start_all()
+      machine.wait_for_unit("goaccess-myapp.service")
+      # wait for goaccess to fully come up
+
+      with subtest("goaccess service starts"):
+          machine.wait_until_succeeds(
+              "curl -sSfL http://127.0.0.1/goaccess/myapp/ > /dev/null",
+              timeout=30
+          )
+    '';
+  }
+)
diff --git a/pkgs/by-name/go/goaccess/package.nix b/pkgs/by-name/go/goaccess/package.nix
index 82979ab9de38..c055ff947459 100644
--- a/pkgs/by-name/go/goaccess/package.nix
+++ b/pkgs/by-name/go/goaccess/package.nix
@@ -7,6 +7,7 @@
   libmaxminddb,
   ncurses,
   openssl,
+  nixosTests,
   withGeolocation ? true,
 }:
 
@@ -36,6 +37,8 @@ stdenv.mkDerivation rec {
     "--with-openssl"
   ] ++ lib.optionals withGeolocation [ "--enable-geoip=mmdb" ];
 
+  passthru.tests.moduleTest = nixosTests.goaccess;
+
   meta = with lib; {
     description = "Real-time web log analyzer and interactive viewer that runs in a terminal in *nix systems";
     homepage = "https://goaccess.io";
