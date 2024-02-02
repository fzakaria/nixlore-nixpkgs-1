From: "talyz" <kim.lindberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/parsedmarc: Switch from Elasticsearch to OpenSearch
Date: Fri, 02 Feb 2024 16:58:53 +0000
Message-ID: <285840.patch.de4eabea740e@nixpkgs.nixlore.dev>
In-Reply-To: <285840@nixpkgs.nixlore.dev>
References: <285840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285840/commits/de4eabea740eb049c08218d4c6de8a9f504250ad
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switch to OpenSearch, an open source and compatible fork of
Elasticsearch, as the default locally deployed search engine. This
means it's once again possible to run parsedmarc without unfree
packages and the tests should therefore run in CI.
---
 .../manual/release-notes/rl-2405.section.md   |  2 +
 .../modules/services/monitoring/parsedmarc.md |  8 +-
 .../services/monitoring/parsedmarc.nix        | 76 +++++++++----------
 nixos/tests/parsedmarc/default.nix            | 30 ++++----
 4 files changed, 55 insertions(+), 61 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
index 06c3e1949b70..13bb467504ae 100644
--- a/nixos/doc/manual/release-notes/rl-2405.section.md
+++ b/nixos/doc/manual/release-notes/rl-2405.section.md
@@ -228,6 +228,8 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
   - The `erlang_node_short_name`, `erlang_node_name`, `port` and `options` configuration parameters are gone, and have been replaced with an `environment` parameter.
     Use the appropriate [environment variables](https://hexdocs.pm/livebook/readme.html#environment-variables) inside `environment` to configure the service instead.
 
+- The [`parsedmarc`](#module-services-parsedmarc) module has switched its default search engine from Elasticsearch to OpenSearch, since Elasticsearch is no longer open source. The `services.parsedmarc.provision.elasticsearch` option has been replaced by [`services.parsedmarc.provision.opensearch`](#opt-services.parsedmarc.provision.opensearch).
+
 ## Other Notable Changes {#sec-release-24.05-notable-changes}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/services/monitoring/parsedmarc.md b/nixos/modules/services/monitoring/parsedmarc.md
index eac07e0cc9fe..f644c98a4b21 100644
--- a/nixos/modules/services/monitoring/parsedmarc.md
+++ b/nixos/modules/services/monitoring/parsedmarc.md
@@ -2,12 +2,12 @@
 [parsedmarc](https://domainaware.github.io/parsedmarc/) is a service
 which parses incoming [DMARC](https://dmarc.org/) reports and stores
 or sends them to a downstream service for further analysis. In
-combination with Elasticsearch, Grafana and the included Grafana
+combination with OpenSearch, Grafana and the included Grafana
 dashboard, it provides a handy overview of DMARC reports over time.
 
 ## Basic usage {#module-services-parsedmarc-basic-usage}
 A very minimal setup which reads incoming reports from an external
-email address and saves them to a local Elasticsearch instance looks
+email address and saves them to a local OpenSearch instance looks
 like this:
 
 ```nix
@@ -53,7 +53,7 @@ services.parsedmarc = {
 The reports can be visualized and summarized with parsedmarc's
 official Grafana dashboard. For all views to work, and for the data to
 be complete, GeoIP databases are also required. The following example
-shows a basic deployment where the provisioned Elasticsearch instance
+shows a basic deployment where the provisioned OpenSearch instance
 is automatically added as a Grafana datasource, and the dashboard is
 added to Grafana as well.
 
@@ -99,7 +99,7 @@ services.nginx = {
   recommendedOptimisation = true;
   recommendedGzipSettings = true;
   recommendedProxySettings = true;
-  upstreams.grafana.servers."unix:/${config.services.grafana.socket}" = {};
+  upstreams.grafana.servers."unix:/${config.services.grafana.settings.server.socket}" = {};
   virtualHosts.${url} = {
     root = config.services.grafana.staticRootPath;
     enableACME = true;
diff --git a/nixos/modules/services/monitoring/parsedmarc.nix b/nixos/modules/services/monitoring/parsedmarc.nix
index a146e7ab9543..cddda7e639bd 100644
--- a/nixos/modules/services/monitoring/parsedmarc.nix
+++ b/nixos/modules/services/monitoring/parsedmarc.nix
@@ -5,7 +5,7 @@ let
   opt = options.services.parsedmarc;
   isSecret = v: isAttrs v && v ? _secret && isString v._secret;
   ini = pkgs.formats.ini {
-    mkKeyValue = lib.flip lib.generators.mkKeyValueDefault "=" rec {
+    mkKeyValue = lib.flip lib.generators.mkKeyValueDefault "=" {
       mkValueString = v:
         if isInt           v then toString v
         else if isString   v then v
@@ -15,9 +15,13 @@ let
         else throw "unsupported type ${typeOf v}: ${(lib.generators.toPretty {}) v}";
     };
   };
-  inherit (builtins) elem isAttrs isString isInt isList typeOf hashString;
+  inherit (builtins) elem isAttrs isString isInt typeOf hashString;
 in
 {
+  imports = [
+    (lib.mkRemovedOptionModule [ "services" "parsedmarc" "provision" "elasticsearch" ] "Provisioning Elasticsearch is no longer supported. Use `services.parsedmarc.provision.opensearch' instead or manage Elasticsearch manually.")
+  ];
+
   options.services.parsedmarc = {
 
     enable = lib.mkEnableOption (lib.mdDoc ''
@@ -79,27 +83,27 @@ in
         '';
       };
 
-      elasticsearch = lib.mkOption {
+      opensearch = lib.mkOption {
         type = lib.types.bool;
         default = true;
         description = lib.mdDoc ''
-          Whether to set up and use a local instance of Elasticsearch.
+          Whether to set up and use a local instance of OpenSearch.
         '';
       };
 
       grafana = {
         datasource = lib.mkOption {
           type = lib.types.bool;
-          default = cfg.provision.elasticsearch && config.services.grafana.enable;
+          default = cfg.provision.opensearch && config.services.grafana.enable;
           defaultText = lib.literalExpression ''
-            config.${opt.provision.elasticsearch} && config.${options.services.grafana.enable}
+            config.${opt.provision.opensearch} && config.${options.services.grafana.enable}
           '';
-          apply = x: x && cfg.provision.elasticsearch;
+          apply = x: x && cfg.provision.opensearch;
           description = lib.mdDoc ''
-            Whether the automatically provisioned Elasticsearch
+            Whether the automatically provisioned OpenSearch
             instance should be added as a grafana datasource. Has no
             effect unless
-            [](#opt-services.parsedmarc.provision.elasticsearch)
+            [](#opt-services.parsedmarc.provision.opensearch)
             is also enabled.
           '';
         };
@@ -160,7 +164,7 @@ in
               type = lib.types.bool;
               default = true;
               description = lib.mdDoc ''
-                Save aggregate report data to Elasticsearch and/or Splunk.
+                Save aggregate report data to OpenSearch/Elasticsearch and/or Splunk.
               '';
             };
 
@@ -168,7 +172,7 @@ in
               type = lib.types.bool;
               default = true;
               description = lib.mdDoc ''
-                Save forensic report data to Elasticsearch and/or Splunk.
+                Save forensic report data to OpenSearch/Elasticsearch and/or Splunk.
               '';
             };
           };
@@ -311,8 +315,8 @@ in
               type = with lib.types; listOf str;
               apply = x: if x == [] then null else lib.concatStringsSep "," x;
               description = lib.mdDoc ''
-                A list of Elasticsearch hosts to push parsed reports
-                to.
+                A list of OpenSearch/Elasticsearch hosts to push
+                parsed reports to.
               '';
             };
 
@@ -320,8 +324,8 @@ in
               type = with lib.types; nullOr str;
               default = null;
               description = lib.mdDoc ''
-                Username to use when connecting to Elasticsearch, if
-                required.
+                Username to use when connecting to
+                OpenSearch/Elasticsearch, if required.
               '';
             };
 
@@ -329,8 +333,8 @@ in
               type = with lib.types; nullOr (either path (attrsOf path));
               default = null;
               description = lib.mdDoc ''
-                The password to use when connecting to Elasticsearch,
-                if required.
+                The password to use when connecting to
+                OpenSearch/Elasticsearch, if required.
 
                 Always handled as a secret whether the value is
                 wrapped in a `{ _secret = ...; }`
@@ -373,7 +377,7 @@ in
       movedOptions = [ "reports_folder" "archive_folder" "watch" "delete" "test" "batch_size" ];
     in builtins.map deprecationWarning (builtins.filter hasImapOpt movedOptions);
 
-    services.elasticsearch.enable = lib.mkDefault cfg.provision.elasticsearch;
+    services.opensearch.enable = lib.mkDefault cfg.provision.opensearch;
 
     services.geoipupdate = lib.mkIf cfg.provision.geoIp {
       enable = true;
@@ -412,29 +416,19 @@ in
         enable = cfg.provision.grafana.datasource || cfg.provision.grafana.dashboard;
         datasources.settings.datasources =
           let
-            esVersion = lib.getVersion config.services.elasticsearch.package;
+            mkSource = name: {
+              inherit name;
+              type = "elasticsearch";
+              access = "proxy";
+              url = "http://localhost:9200";
+              jsonData = {
+                timeField = "date_range";
+              };
+            };
           in
             lib.mkIf cfg.provision.grafana.datasource [
-              {
-                name = "dmarc-ag";
-                type = "elasticsearch";
-                access = "proxy";
-                url = "http://localhost:9200";
-                jsonData = {
-                  timeField = "date_range";
-                  inherit esVersion;
-                };
-              }
-              {
-                name = "dmarc-fo";
-                type = "elasticsearch";
-                access = "proxy";
-                url = "http://localhost:9200";
-                jsonData = {
-                  timeField = "date_range";
-                  inherit esVersion;
-                };
-              }
+              (mkSource "dmarc-ag")
+              (mkSource "dmarc-fo")
             ];
         dashboards.settings.providers = lib.mkIf cfg.provision.grafana.dashboard [{
           name = "parsedmarc";
@@ -444,7 +438,7 @@ in
     };
 
     services.parsedmarc.settings = lib.mkMerge [
-      (lib.mkIf cfg.provision.elasticsearch {
+      (lib.mkIf cfg.provision.opensearch {
         elasticsearch = {
           hosts = [ "localhost:9200" ];
           ssl = false;
@@ -484,7 +478,7 @@ in
       in
         {
           wantedBy = [ "multi-user.target" ];
-          after = [ "postfix.service" "dovecot2.service" "elasticsearch.service" ];
+          after = [ "postfix.service" "dovecot2.service" "opensearch.service" ];
           path = with pkgs; [ replace-secret openssl shadow ];
           serviceConfig = {
             ExecStartPre = let
diff --git a/nixos/tests/parsedmarc/default.nix b/nixos/tests/parsedmarc/default.nix
index 1feadcb7f39b..06b255d2e4ae 100644
--- a/nixos/tests/parsedmarc/default.nix
+++ b/nixos/tests/parsedmarc/default.nix
@@ -92,27 +92,26 @@ in
 
       testScript = { nodes }:
         let
-          esPort = toString nodes.parsedmarc.config.services.elasticsearch.port;
-          valueObject = lib.optionalString (lib.versionAtLeast nodes.parsedmarc.config.services.elasticsearch.package.version "7") ".value";
+          osPort = toString nodes.parsedmarc.services.opensearch.settings."http.port";
         in ''
           parsedmarc.start()
           parsedmarc.wait_for_unit("postfix.service")
           parsedmarc.wait_for_unit("dovecot2.service")
           parsedmarc.wait_for_unit("parsedmarc.service")
           parsedmarc.wait_until_succeeds(
-              "curl -sS -f http://localhost:${esPort}"
+              "curl -sS -f http://localhost:${osPort}"
           )
 
           parsedmarc.fail(
-              "curl -sS -f http://localhost:${esPort}/_search?q=report_id:2940"
+              "curl -sS -f http://localhost:${osPort}/_search?q=report_id:2940"
               + " | tee /dev/console"
-              + " | jq -es 'if . == [] then null else .[] | .hits.total${valueObject} > 0 end'"
+              + " | jq -es 'if . == [] then null else .[] | .hits.total.value > 0 end'"
           )
           parsedmarc.succeed("send-email")
           parsedmarc.wait_until_succeeds(
-              "curl -sS -f http://localhost:${esPort}/_search?q=report_id:2940"
+              "curl -sS -f http://localhost:${osPort}/_search?q=report_id:2940"
               + " | tee /dev/console"
-              + " | jq -es 'if . == [] then null else .[] | .hits.total${valueObject} > 0 end'"
+              + " | jq -es 'if . == [] then null else .[] | .hits.total.value > 0 end'"
           )
         '';
     };
@@ -141,7 +140,7 @@ in
 
               networking.extraHosts = ''
                 127.0.0.1 ${parsedmarcDomain}
-                ${nodes.mail.config.networking.primaryIPAddress} ${mailDomain}
+                ${nodes.mail.networking.primaryIPAddress} ${mailDomain}
               '';
 
               services.parsedmarc = {
@@ -168,7 +167,7 @@ in
 
               networking.extraHosts = ''
                 127.0.0.1 ${mailDomain}
-                ${nodes.parsedmarc.config.networking.primaryIPAddress} ${parsedmarcDomain}
+                ${nodes.parsedmarc.networking.primaryIPAddress} ${parsedmarcDomain}
               '';
 
               services.dovecot2 = {
@@ -201,8 +200,7 @@ in
 
         testScript = { nodes }:
           let
-            esPort = toString nodes.parsedmarc.config.services.elasticsearch.port;
-            valueObject = lib.optionalString (lib.versionAtLeast nodes.parsedmarc.config.services.elasticsearch.package.version "7") ".value";
+            osPort = toString nodes.parsedmarc.services.opensearch.settings."http.port";
           in ''
             mail.start()
             mail.wait_for_unit("postfix.service")
@@ -211,19 +209,19 @@ in
             parsedmarc.start()
             parsedmarc.wait_for_unit("parsedmarc.service")
             parsedmarc.wait_until_succeeds(
-                "curl -sS -f http://localhost:${esPort}"
+                "curl -sS -f http://localhost:${osPort}"
             )
 
             parsedmarc.fail(
-                "curl -sS -f http://localhost:${esPort}/_search?q=report_id:2940"
+                "curl -sS -f http://localhost:${osPort}/_search?q=report_id:2940"
                 + " | tee /dev/console"
-                + " | jq -es 'if . == [] then null else .[] | .hits.total${valueObject} > 0 end'"
+                + " | jq -es 'if . == [] then null else .[] | .hits.total.value > 0 end'"
             )
             mail.succeed("send-email")
             parsedmarc.wait_until_succeeds(
-                "curl -sS -f http://localhost:${esPort}/_search?q=report_id:2940"
+                "curl -sS -f http://localhost:${osPort}/_search?q=report_id:2940"
                 + " | tee /dev/console"
-                + " | jq -es 'if . == [] then null else .[] | .hits.total${valueObject} > 0 end'"
+                + " | jq -es 'if . == [] then null else .[] | .hits.total.value > 0 end'"
             )
           '';
       };
