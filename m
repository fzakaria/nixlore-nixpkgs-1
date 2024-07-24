From: "Stephen Huan" <stephen.huan@cgdct.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/geoclue2: add static source
Date: Wed, 24 Jul 2024 13:38:52 +0000
Message-ID: <329654.patch.2e4e815d7ad2@nixpkgs.nixlore.dev>
In-Reply-To: <329654@nixpkgs.nixlore.dev>
References: <329654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329654/commits/2e4e815d7ad2ae5567cd3261a2e73c388174d471
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktops/geoclue2.nix | 281 +++++++++++++------
 1 file changed, 202 insertions(+), 79 deletions(-)

diff --git a/nixos/modules/services/desktops/geoclue2.nix b/nixos/modules/services/desktops/geoclue2.nix
index 16d1cb17ca06..1e408890082d 100644
--- a/nixos/modules/services/desktops/geoclue2.nix
+++ b/nixos/modules/services/desktops/geoclue2.nix
@@ -68,6 +68,56 @@ let
       };
     };
 
+  locationConfigModule = lib.types.submodule {
+    options = {
+      latitude = lib.mkOption {
+        type = lib.types.float;
+        default = config.location.latitude;
+        defaultText = lib.literalExpression "config.location.latitude";
+        description = ''
+          Latitude in decimal degrees.
+          Positive values are north of the equator; negative values
+          are south.
+        '';
+      };
+
+      longitude = lib.mkOption {
+        type = lib.types.float;
+        default = config.location.longitude;
+        defaultText = lib.literalExpression "config.location.longitude";
+        description = ''
+          Longitude in decimal degrees.
+          Positive values are north of the equator; negative values
+          are south.
+        '';
+      };
+
+      altitude = lib.mkOption {
+        type = lib.types.number;
+        description = ''
+          Elevation of this location, in metres above sea level.
+        '';
+      };
+
+      accuracyRadius = lib.mkOption {
+        type = lib.types.numbers.nonnegative;
+        description = ''
+          Reported accuracy level, in metres. This value denotes
+          a radius around the given location.
+        '';
+      };
+
+      comment = lib.mkOption {
+        type = lib.types.lines;
+        description = ''
+          A free-form textual description of this location.
+          The value is only used as a comment in the configuration
+          file -- it is not parsed by Geoclue.
+        '';
+        default = "Geoclue static-source configuration";
+      };
+    };
+  };
 in
 {
 
@@ -183,6 +233,29 @@ in
         '';
       };
 
+      staticSource = {
+        enable = lib.mkEnableOption "Geoclue fixed location source";
+        location = lib.mkOption {
+          description = ''
+            A fixed location, which will be stored in the text file
+            {file}`/etc/geolocation`.
+            The map projection and co-ordinate system are not specified,
+            so assume they are whatever Geoclue is using.
+          '';
+          type = locationConfigModule;
+          example = {
+            comment = ''
+              Example location of a machine inside the torch of
+              the Statue of Liberty.
+            '';
+            latitude = 40.6893129;
+            longitude = -74.0445531;
+            altitude = 96;
+            accuracyRadius = 1.83;
+          };
+        };
+      };
+
       appConfig = lib.mkOption {
         type = lib.types.attrsOf appConfigModule;
         default = { };
@@ -203,98 +276,148 @@ in
   };
 
   ###### implementation
-  config = lib.mkIf cfg.enable {
-
-    environment.systemPackages = [ cfg.package ];
+  config = lib.mkMerge [
+    (lib.mkIf cfg.enable {
 
-    services.dbus.packages = [ cfg.package ];
+      environment.systemPackages = [ cfg.package ];
 
-    systemd.packages = [ cfg.package ];
+      services.dbus.packages = [ cfg.package ];
 
-    # we cannot use DynamicUser as we need the the geoclue user to exist for the
-    # dbus policy to work
-    users = {
-      users.geoclue = {
-        isSystemUser = true;
-        home = "/var/lib/geoclue";
-        group = "geoclue";
-        description = "Geoinformation service";
-      };
+      systemd.packages = [ cfg.package ];
 
-      groups.geoclue = { };
-    };
+      # we cannot use DynamicUser as we need the the geoclue user to exist for the
+      # dbus policy to work
+      users = {
+        users.geoclue = {
+          isSystemUser = true;
+          home = "/var/lib/geoclue";
+          group = "geoclue";
+          description = "Geoinformation service";
+        };
 
-    systemd.services.geoclue = {
-      wants = lib.optionals cfg.enableWifi [ "network-online.target" ];
-      after = lib.optionals cfg.enableWifi [ "network-online.target" ];
-      # restart geoclue service when the configuration changes
-      restartTriggers = [
-        config.environment.etc."geoclue/geoclue.conf".source
-      ];
-      serviceConfig.StateDirectory = "geoclue";
-    };
+        groups.geoclue = { };
+      };
 
-    # this needs to run as a user service, since it's associated with the
-    # user who is making the requests
-    systemd.user.services = lib.mkIf cfg.enableDemoAgent {
-      geoclue-agent = {
-        description = "Geoclue agent";
-        # this should really be `partOf = [ "geoclue.service" ]`, but
-        # we can't be part of a system service, and the agent should
-        # be okay with the main service coming and going
-        wantedBy = [ "default.target" ];
+      systemd.services.geoclue = {
         wants = lib.optionals cfg.enableWifi [ "network-online.target" ];
         after = lib.optionals cfg.enableWifi [ "network-online.target" ];
-        unitConfig.ConditionUser = "!@system";
-        serviceConfig = {
-          Type = "exec";
-          ExecStart = "${cfg.package}/libexec/geoclue-2.0/demos/agent";
-          Restart = "on-failure";
-          PrivateTmp = true;
+        # restart geoclue service when the configuration changes
+        restartTriggers = [
+          config.environment.etc."geoclue/geoclue.conf".source
+        ];
+        serviceConfig.StateDirectory = "geoclue";
+      };
+
+      # this needs to run as a user service, since it's associated with the
+      # user who is making the requests
+      systemd.user.services = lib.mkIf cfg.enableDemoAgent {
+        geoclue-agent = {
+          description = "Geoclue agent";
+          # this should really be `partOf = [ "geoclue.service" ]`, but
+          # we can't be part of a system service, and the agent should
+          # be okay with the main service coming and going
+          wantedBy = [ "default.target" ];
+          wants = lib.optionals cfg.enableWifi [ "network-online.target" ];
+          after = lib.optionals cfg.enableWifi [ "network-online.target" ];
+          unitConfig.ConditionUser = "!@system";
+          serviceConfig = {
+            Type = "exec";
+            ExecStart = "${cfg.package}/libexec/geoclue-2.0/demos/agent";
+            Restart = "on-failure";
+            PrivateTmp = true;
+          };
         };
       };
-    };
 
-    services.geoclue2.appConfig.epiphany = {
-      isAllowed = true;
-      isSystem = false;
-    };
+      services.geoclue2.appConfig.epiphany = {
+        isAllowed = true;
+        isSystem = false;
+      };
 
-    services.geoclue2.appConfig.firefox = {
-      isAllowed = true;
-      isSystem = false;
-    };
+      services.geoclue2.appConfig.firefox = {
+        isAllowed = true;
+        isSystem = false;
+      };
 
-    environment.etc."geoclue/geoclue.conf".text = lib.generators.toINI { } (
-      {
-        agent = {
-          whitelist = lib.concatStringsSep ";" (
-            lib.optional cfg.enableDemoAgent "geoclue-demo-agent" ++ defaultWhitelist
-          );
-        };
-        network-nmea = {
-          enable = cfg.enableNmea;
-        };
-        "3g" = {
-          enable = cfg.enable3G;
-        };
-        cdma = {
-          enable = cfg.enableCDMA;
-        };
-        modem-gps = {
-          enable = cfg.enableModemGPS;
-        };
-        wifi = {
-          enable = cfg.enableWifi;
-          url = cfg.geoProviderUrl;
-          submit-data = lib.boolToString cfg.submitData;
-          submission-url = cfg.submissionUrl;
-          submission-nick = cfg.submissionNick;
-        };
-      }
-      // lib.mapAttrs' appConfigToINICompatible cfg.appConfig
-    );
-  };
+      environment.etc."geoclue/geoclue.conf".text = lib.generators.toINI { } (
+        {
+          agent = {
+            whitelist = lib.concatStringsSep ";" (
+              lib.optional cfg.enableDemoAgent "geoclue-demo-agent" ++ defaultWhitelist
+            );
+          };
+          network-nmea = {
+            enable = cfg.enableNmea;
+          };
+          "3g" = {
+            enable = cfg.enable3G;
+          };
+          cdma = {
+            enable = cfg.enableCDMA;
+          };
+          modem-gps = {
+            enable = cfg.enableModemGPS;
+          };
+          wifi = {
+            enable = cfg.enableWifi;
+            url = cfg.geoProviderUrl;
+            submit-data = lib.boolToString cfg.submitData;
+            submission-url = cfg.submissionUrl;
+            submission-nick = cfg.submissionNick;
+          };
+        }
+        // lib.mapAttrs' appConfigToINICompatible cfg.appConfig
+      );
+    })
+    (lib.mkIf cfg.staticSource.enable {
+      services.geoclue2 = {
+        enableNmea = lib.mkDefault false;
+        enable3G = lib.mkDefault false;
+        enableCDMA = lib.mkDefault false;
+        enableModemGPS = lib.mkDefault false;
+        enableWifi = lib.mkDefault false;
+      };
+
+      environment.etc."geoclue/conf.d/static.conf".text = ''
+        # Position is configured in /etc/geolocation
+        [static-source]
+        enable=true
+      '';
+
+      environment.etc.geolocation = {
+        user = lib.mkDefault "geoclue";
+        group = lib.mkDefault "geoclue";
+        mode = lib.mkDefault "0600";
+        text =
+          let
+            header = lib.optionals (cfg.staticSource.location.comment != "") (
+              map (line: "# ${line}\n") (lib.splitString "\n" cfg.staticSource.location.comment)
+            );
+            attrLine =
+              attr:
+              let
+                value = toString cfg.staticSource.location.${attr};
+                padding = lib.max 1 (20 - lib.stringLength value);
+                pad = lib.strings.replicate padding " ";
+                comment = "# ${attr}";
+              in
+              lib.concatStrings [
+                value
+                pad
+                comment
+                "\n"
+              ];
+            data = map attrLine [
+              "latitude"
+              "longitude"
+              "altitude"
+              "accuracyRadius"
+            ];
+          in
+          lib.concatStrings (header ++ data);
+      };
+    })
+  ];
 
   meta = with lib; {
     maintainers = with maintainers; [ ] ++ teams.pantheon.members;
