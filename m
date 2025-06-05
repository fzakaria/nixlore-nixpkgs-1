From: "Luke Bailey" <baileylu@tcd.ie>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/graphhopper: init module
Date: Thu, 05 Jun 2025 20:47:34 +0000
Message-ID: <414333.patch.fc245e7e91c6@nixpkgs.nixlore.dev>
In-Reply-To: <414333@nixpkgs.nixlore.dev>
References: <414333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414333/commits/fc245e7e91c6b2aa2ceba1746fabdac970df25cc
X-GitHub-Login: baileylu121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/redirects.json                            |   2 +-
 nixos/doc/manual/redirects.json               |  12 +
 .../manual/release-notes/rl-2511.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 .../computing/graphhopper/graphhopper.md      | 107 +++++++++
 .../computing/graphhopper/graphhopper.nix     | 219 ++++++++++++++++++
 6 files changed, 342 insertions(+), 1 deletion(-)
 create mode 100644 nixos/modules/services/computing/graphhopper/graphhopper.md
 create mode 100644 nixos/modules/services/computing/graphhopper/graphhopper.nix

diff --git a/doc/redirects.json b/doc/redirects.json
index 4175d8ef4c91..2cfd7177fe80 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -3027,7 +3027,7 @@
   "ex-buildGoModule": [
     "index.html#ex-buildGoModule"
   ],
-  "ssec-go-toolchain-versions" : [
+  "ssec-go-toolchain-versions": [
     "index.html#ssec-go-toolchain-versions"
   ],
   "buildGoModule-goModules-override": [
diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index 922d806b4e16..4bf430375e6f 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -59,6 +59,18 @@
   "module-services-firefox-syncserver-clients-desktop": [
     "index.html#module-services-firefox-syncserver-clients-desktop"
   ],
+  "module-services-graphhopper": [
+    "index.html#module-services-graphhopper"
+  ],
+  "module-services-graphhopper-basic-usage": [
+    "index.html#module-services-graphhopper-basic-usage"
+  ],
+  "module-services-graphhopper-basic-usage-sourcing-data": [
+    "index.html#module-services-graphhopper-basic-usage-sourcing-data"
+  ],
+  "module-services-graphhopper-extended-options": [
+    "index.html#module-services-graphhopper-extended-options"
+  ],
   "module-services-opencloud": [
     "index.html#module-services-opencloud"
   ],
diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
index 936b7b6db516..df5910995ec8 100644
--- a/nixos/doc/manual/release-notes/rl-2511.section.md
+++ b/nixos/doc/manual/release-notes/rl-2511.section.md
@@ -52,6 +52,8 @@
 
 - [mautrix-discord](https://github.com/mautrix/discord), a Matrix-Discord puppeting/relay bridge. Available as [services.mautrix-discord](#opt-services.mautrix-discord.enable).
 
+- [graphhopper](https://github.com/graphhopper/graphhopper), a high-performance routing engine for OpenStreetMap and GTFS data. Available as [services.graphhopper](#opt-services.graphhopper.enable).
+
 ## Backward Incompatibilities {#sec-release-25.11-incompatibilities}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 5eb40adc5647..639f49e57900 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -481,6 +481,7 @@
   ./services/cluster/spark/default.nix
   ./services/computing/boinc/client.nix
   ./services/computing/foldingathome/client.nix
+  ./services/computing/graphhopper/graphhopper.nix
   ./services/computing/slurm/slurm.nix
   ./services/computing/torque/mom.nix
   ./services/computing/torque/server.nix
diff --git a/nixos/modules/services/computing/graphhopper/graphhopper.md b/nixos/modules/services/computing/graphhopper/graphhopper.md
new file mode 100644
index 000000000000..6672194acda9
--- /dev/null
+++ b/nixos/modules/services/computing/graphhopper/graphhopper.md
@@ -0,0 +1,107 @@
+# GraphHopper {#module-services-graphhopper}
+
+[GraphHopper](https://www.graphhopper.com/) is a fast and memory-efficient routing engine for [OpenStreetMap](https://www.openstreetmap.org)
+
+## Basic Usage {#module-services-graphhopper-basic-usage}
+
+The most simple usage of the GraphHopper service would look something like:
+
+```nix
+{ pkgs, lib, ... }:
+let
+  osm-data = pkgs.fetchurl {
+    url = "https://download.geofabrik.de/antarctica-140101.osm.pbf";
+    hash = "sha256-6wxFxsCnKYotddUCsv3ioe8k+EhDViMG3jbtDMwbXsw=";
+  };
+  gtfs-data = pkgs.fetchurl {
+    url = "https://github.com/google/transit/blob/master/gtfs/spec/en/examples/sample-feed-1.zip?raw=true";
+    hash = "sha256-RkBPkbj4Ur8QN/eQGrwhXZHRu+KkNixbAqP5ztU8jWU=";
+  };
+in
+{
+  services.graphhopper = {
+    enable = true;
+    datareaderFile = osm-data; # Maps to "graphhopper.datareader.file"
+    gtfsFile = gtfs-data; # Maps to "graphhopper.gtfs.file"
+  };
+}
+```
+
+Both `datareaderFile` and `gtfsFile` are mandatory fields as you must select which OSM source data and GTFS data you wish to use with the service.
+
+### Sourcing Data {#module-services-graphhopper-basic-usage-sourcing-data}
+
+Some recommended ways to acquire these datasets are:
+
+| Data Type           | Suggested Source                       |
+| ------------------- | -------------------------------------- |
+| OpenStreetMap Data  | [Geofabrik](https://www.geofabrik.de/) |
+| GTFS Data           | [GTFS.org](https://gtfs.org/)          |
+
+## Extended Options {#module-services-graphhopper-extended-options}
+
+A more advanced configuration of graphhopper may look like:
+
+```nix
+{ pkgs, ... }:
+# OSM/GTFS sources omitted - see `Basic Usage`
+{
+  services.graphhopper = {
+    enable = true;
+    datareaderFile = osm-data;
+    gtfsFile = gtfs-data;
+
+    # Customise the cache location graphhopper uses
+    # Must be accessible by the systemd DynamicUser for graphhopper
+    graphLocation = "/home/graphhopper/cache";
+
+    # Configuration for the graphhopper dropwizard service
+    server = {
+      application_connectors = [
+        {
+          type = "http";
+          port = 8989;
+          bind_host = "localhost";
+        }
+      ];
+      admin_connectors = [
+        {
+          type = "http";
+          port = 8990;
+          bind_host = "localhost";
+        }
+      ];
+    };
+
+    # OSM highways to ignore when building the graph
+    ignoredHighways = [
+      "motorway"
+      "trunk"
+    ];
+
+    # GraphHopper profiles to build for the dataset
+    profiles = [
+      {
+        name = "foot";
+        custom_model_files = [ "foot.json" ];
+      }
+    ];
+
+    # Values to encode for the graph
+    encodedValues = "foot_access, foot_average_speed, foot_priority, hike_rating, mtb_rating, country, road_class";
+
+    # Define any extra configuration that isn't directly mapped to a nix option here:
+    # NOTE: GraphHopper config tends to have a lot of options labelled `x.y.z`.
+    # In order to use these properly they should be string escaped like `"x.y.z."`
+    extraConfig = {
+      graphhopper."graph.elevation.dataaccess" = "RAM_STORE";
+    };
+
+    # Include extra configuration in yaml format instead of nix
+    extraYmlConfig = ''
+      graphhopper:
+        graph.elevation.dataaccess: RAM_STORE
+    '';
+  };
+}
+```
diff --git a/nixos/modules/services/computing/graphhopper/graphhopper.nix b/nixos/modules/services/computing/graphhopper/graphhopper.nix
new file mode 100644
index 000000000000..37b383944b73
--- /dev/null
+++ b/nixos/modules/services/computing/graphhopper/graphhopper.nix
@@ -0,0 +1,219 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.graphhopper;
+in
+{
+  options.services.graphhopper = {
+    enable = lib.mkEnableOption "Fast and memory-efficient routing engine for OpenStreetMap";
+    package = lib.mkPackageOption pkgs "graphhopper" { };
+
+    graphLocation = lib.mkOption {
+      type = lib.types.str;
+      default = "/var/cache/graphhopper";
+      example = "/var/cache/graphhopper";
+      description = "The location to place the graph cache in (must be owned by the graphhopper systemd DynamicUser) - equivalent to `graph.location` field in graphhopper yml config.";
+    };
+
+    datareaderFile = lib.mkOption {
+      type = lib.types.pathInStore;
+      example = ''
+        pkgs.fetchurl {
+                url = "https://download.geofabrik.de/antarctica-140101.osm.pbf";
+                hash = "sha256-6wxFxsCnKYotddUCsv3ioe8k+EhDViMG3jbtDMwbXsw=";
+              }'';
+      description = "The OSM data to use with graphhopper - equivalent to `datareader.file` field in graphhopper yml config.";
+    };
+
+    gtfsFile = lib.mkOption {
+      type = lib.types.pathInStore;
+      example = ''
+        pkgs.fetchurl {
+                url = "https://github.com/google/transit/blob/master/gtfs/spec/en/examples/sample-feed-1.zip?raw=true";
+                hash = "sha256-RkBPkbj4Ur8QN/eQGrwhXZHRu+KkNixbAqP5ztU8jWU=";
+              }'';
+      description = "The GTFS data to use with graphhopper - equivalent to `gtfs.file` field in graphhopper yml config.";
+    };
+
+    server = lib.mkOption {
+      type = lib.types.attrs;
+      example = {
+        application_connectors = [
+          {
+            type = "http";
+            port = 8989;
+            bind_host = "localhost";
+          }
+        ];
+        admin_connectors = [
+          {
+            type = "http";
+            port = 8990;
+            bind_host = "localhost";
+          }
+        ];
+      };
+      default = {
+        application_connectors = [
+          {
+            type = "http";
+            port = 8989;
+            bind_host = "localhost";
+          }
+        ];
+        admin_connectors = [
+          {
+            type = "http";
+            port = 8990;
+            bind_host = "localhost";
+          }
+        ];
+      };
+      description = "Graphhopper dropwizard server configuration settings";
+    };
+
+    ignoredHighways = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
+      example = [
+        "cycleway"
+        "motorway"
+        "trunk"
+      ];
+      default = [
+        "motorway"
+        "trunk"
+      ];
+      description = "Ignored OpenStreetMap highways - maps to `import.osm.ignored_highways`.";
+    };
+
+    profiles = lib.mkOption {
+      type = lib.types.listOf lib.types.attrs;
+      example = [
+        {
+          name = "foot";
+          custom_model_files = [ "foot.json" ];
+        }
+        {
+          name = "pt";
+          custom_model_files = [ "bus.json" ];
+        }
+      ];
+      default = [
+        {
+          name = "foot";
+          custom_model_files = [ "foot.json" ];
+        }
+      ];
+      description = "Graphhopper profiles to use";
+    };
+
+    encodedValues = lib.mkOption {
+      type = lib.types.str;
+      example = "foot_access, foot_average_speed, foot_priority, hike_rating, mtb_rating, country, road_class, road_access, max_weight, max_width, max_height, bus_access, car_average_speed";
+      default = "foot_access, foot_average_speed, foot_priority, hike_rating, mtb_rating, country, road_class";
+      description = "Encoded values to use for the graph";
+    };
+
+    extraConfig = lib.mkOption {
+      type = lib.types.attrs;
+      default = { };
+      example = {
+        graphhopper."graph.elevation.dataaccess" = "RAM_STORE";
+      };
+      description = "Extra configuration to be converted to yml and passed to graphhopper. See https://github.com/graphhopper/graphhopper/blob/master/config-example.yml";
+    };
+
+    extraYmlConfig = lib.mkOption {
+      type = lib.types.str;
+      default = "";
+      example = ''
+        graphhopper:
+          graph.elevation.dataaccess: RAM_STORE
+      '';
+      description = "An extra inline yml string to be appended to the end of `extraConfig`";
+    };
+  };
+
+  config = lib.mkIf cfg.enable (
+    let
+      with-nix-options = lib.recursiveUpdate cfg.extraConfig {
+        graphhopper = {
+          "graph.location" = cfg.graphLocation;
+          "datareader.file" = cfg.datareaderFile;
+          "gtfs.file" = cfg.gtfsFile;
+          "import.osm.ignored_highways" = cfg.ignoredHighways;
+          "graph.encoded_values" = cfg.encodedValues;
+          profiles = cfg.profiles;
+        };
+        server = cfg.server;
+      };
+
+      graphhopper-config = pkgs.callPackage (
+        { runCommand, remarshal_0_17 }:
+        runCommand "graphhopper-config.yml"
+          {
+            nativeBuildInputs = [ remarshal_0_17 ];
+            value = builtins.toJSON with-nix-options;
+            passAsFile = [ "value" ];
+            preferLocalBuild = true;
+          }
+          ''
+            json2yaml "$valuePath" "$out"
+
+            echo "${cfg.extraYmlConfig}" >> "$out"
+          ''
+      ) { };
+    in
+    {
+      environment.systemPackages = [ cfg.package ];
+
+      systemd.targets.graphhopper = {
+        description = "GraphHopper Service Ready";
+        wantedBy = [ "multi-user.target" ];
+      };
+
+      systemd.services.graphhopper = {
+        enable = true;
+        description = "GraphHopper Routing Engine";
+        after = [ "network.target" ];
+        wantedBy = [ "graphhopper.target" ];
+
+        serviceConfig = {
+          ExecStart = ''
+            ${cfg.package}/bin/graphhopper server ${graphhopper-config}
+          '';
+
+          DynamicUser = true;
+          CacheDirectory = "graphhopper";
+          WorkingDirectory = "/var/cache/graphhopper";
+
+          Restart = "always";
+
+          RestrictRealtime = true;
+          RestrictNamespaces = true;
+          LockPersonality = true;
+          ProtectKernelModules = true;
+          ProtectKernelTunables = true;
+          ProtectKernelLogs = true;
+          ProtectControlGroups = true;
+          ProtectClock = true;
+          RestrictSUIDSGID = true;
+          SystemCallArchitectures = "native";
+          CapabilityBoundingSet = "";
+          ProtectProc = "invisible";
+        };
+      };
+    }
+  );
+
+  meta = {
+    maintainers = with lib.maintainers; [
+      baileylu
+    ];
+    doc = ./graphhopper.md;
+  };
+}
