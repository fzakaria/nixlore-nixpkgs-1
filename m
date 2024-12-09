From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/shairport-sync: add freeform config
Date: Mon, 09 Dec 2024 21:52:27 +0000
Message-ID: <363739.patch.9246d8f7277f@nixpkgs.nixlore.dev>
In-Reply-To: <363739@nixpkgs.nixlore.dev>
References: <363739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363739/commits/9246d8f7277fc00061477630063ed8604134167a
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/shairport-sync.nix    | 41 +++++++++++++++++--
 1 file changed, 38 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/shairport-sync.nix b/nixos/modules/services/networking/shairport-sync.nix
index 1ca83493ecfc..fe90fc68ba1d 100644
--- a/nixos/modules/services/networking/shairport-sync.nix
+++ b/nixos/modules/services/networking/shairport-sync.nix
@@ -5,7 +5,8 @@ with lib;
 let
 
   cfg = config.services.shairport-sync;
-
+  configFormat = pkgs.formats.libconfig {};
+  configFile = configFormat.generate "shairport-sync.conf" cfg.settings;
 in
 
 {
@@ -29,6 +30,38 @@ in
 
       package = lib.options.mkPackageOption pkgs "shairport-sync" { };
 
+      settings =  mkOption {
+        type = configFormat.type;
+        default = {};
+        example = {
+          general = {
+            name = "NixOS Shairport";
+            output_backend = "pw";
+          };
+          metadata = {
+            enabled = "yes";
+            include_cover_art = "yes";
+            cover_art_cache_directory = "/tmp/shairport-sync/.cache/coverart";
+            pipe_name = "/tmp/shairport-sync-metadata";
+            pipe_timeout = 5000;
+          };
+          mqtt = {
+            enabled = "yes";
+            hostname = "mqtt.server.domain.example";
+            port = 1883;
+            publish_parsed = "yes";
+            publish_cover = "yes";
+          };
+        };
+        description = ''
+          Configuration options for Shairport-Sync.
+
+          See the example [shairport-sync.conf][example-file] for possible options.
+
+          [example-file]: https://github.com/mikebrady/shairport-sync/blob/master/scripts/shairport-sync.conf
+        '';
+      };
+
       arguments = mkOption {
         type = types.str;
         default = "-v -o pa";
@@ -108,8 +141,10 @@ in
         };
       };
 
-    environment.systemPackages = [ cfg.package ];
-
+    environment =  {
+      systemPackages = [ cfg.package ];
+      etc."shairport-sync.conf".source = configFile;
+    };
   };
 
 }
