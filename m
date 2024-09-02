From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/services.rippled: remove `with lib;`
Date: Mon, 02 Sep 2024 20:38:44 +0000
Message-ID: <339106.patch.9ed63429ab7c@nixpkgs.nixlore.dev>
In-Reply-To: <339106@nixpkgs.nixlore.dev>
References: <339106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339106/commits/9ed63429ab7c5afbeb7097e0354b1322c8824e6b
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/rippled.nix | 189 ++++++++++++------------
 1 file changed, 93 insertions(+), 96 deletions(-)

diff --git a/nixos/modules/services/misc/rippled.nix b/nixos/modules/services/misc/rippled.nix
index 3a906f3e714f..5f011dbee4a6 100644
--- a/nixos/modules/services/misc/rippled.nix
+++ b/nixos/modules/services/misc/rippled.nix
@@ -1,7 +1,4 @@
 { config, lib, options, pkgs, ... }:
-
-with lib;
-
 let
   cfg = config.services.rippled;
   opt = options.services.rippled;
@@ -11,28 +8,28 @@ let
   dbCfg = db: ''
     type=${db.type}
     path=${db.path}
-    ${optionalString (db.compression != null) ("compression=${b2i db.compression}") }
-    ${optionalString (db.onlineDelete != null) ("online_delete=${toString db.onlineDelete}")}
-    ${optionalString (db.advisoryDelete != null) ("advisory_delete=${b2i db.advisoryDelete}")}
+    ${lib.optionalString (db.compression != null) ("compression=${b2i db.compression}") }
+    ${lib.optionalString (db.onlineDelete != null) ("online_delete=${toString db.onlineDelete}")}
+    ${lib.optionalString (db.advisoryDelete != null) ("advisory_delete=${b2i db.advisoryDelete}")}
     ${db.extraOpts}
   '';
 
   rippledCfg = ''
     [server]
-    ${concatMapStringsSep "\n" (n: "port_${n}") (attrNames cfg.ports)}
+    ${lib.concatMapStringsSep "\n" (n: "port_${n}") (lib.attrNames cfg.ports)}
 
-    ${concatMapStrings (p: ''
+    ${lib.concatMapStrings (p: ''
     [port_${p.name}]
     ip=${p.ip}
     port=${toString p.port}
-    protocol=${concatStringsSep "," p.protocol}
-    ${optionalString (p.user != "") "user=${p.user}"}
-    ${optionalString (p.password != "") "user=${p.password}"}
-    admin=${concatStringsSep "," p.admin}
-    ${optionalString (p.ssl.key != null) "ssl_key=${p.ssl.key}"}
-    ${optionalString (p.ssl.cert != null) "ssl_cert=${p.ssl.cert}"}
-    ${optionalString (p.ssl.chain != null) "ssl_chain=${p.ssl.chain}"}
-    '') (attrValues cfg.ports)}
+    protocol=${lib.concatStringsSep "," p.protocol}
+    ${lib.optionalString (p.user != "") "user=${p.user}"}
+    ${lib.optionalString (p.password != "") "user=${p.password}"}
+    admin=${lib.concatStringsSep "," p.admin}
+    ${lib.optionalString (p.ssl.key != null) "ssl_key=${p.ssl.key}"}
+    ${lib.optionalString (p.ssl.cert != null) "ssl_cert=${p.ssl.cert}"}
+    ${lib.optionalString (p.ssl.chain != null) "ssl_chain=${p.ssl.chain}"}
+    '') (lib.attrValues cfg.ports)}
 
     [database_path]
     ${cfg.databasePath}
@@ -40,22 +37,22 @@ let
     [node_db]
     ${dbCfg cfg.nodeDb}
 
-    ${optionalString (cfg.tempDb != null) ''
+    ${lib.optionalString (cfg.tempDb != null) ''
     [temp_db]
     ${dbCfg cfg.tempDb}''}
 
-    ${optionalString (cfg.importDb != null) ''
+    ${lib.optionalString (cfg.importDb != null) ''
     [import_db]
     ${dbCfg cfg.importDb}''}
 
     [ips]
-    ${concatStringsSep "\n" cfg.ips}
+    ${lib.concatStringsSep "\n" cfg.ips}
 
     [ips_fixed]
-    ${concatStringsSep "\n" cfg.ipsFixed}
+    ${lib.concatStringsSep "\n" cfg.ipsFixed}
 
     [validators]
-    ${concatStringsSep "\n" cfg.validators}
+    ${lib.concatStringsSep "\n" cfg.validators}
 
     [node_size]
     ${cfg.nodeSize}
@@ -70,9 +67,9 @@ let
     ${toString cfg.validationQuorum}
 
     [sntp_servers]
-    ${concatStringsSep "\n" cfg.sntpServers}
+    ${lib.concatStringsSep "\n" cfg.sntpServers}
 
-    ${optionalString cfg.statsd.enable ''
+    ${lib.optionalString cfg.statsd.enable ''
     [insight]
     server=statsd
     address=${cfg.statsd.address}
@@ -85,70 +82,70 @@ let
 
   portOptions = { name, ...}: {
     options = {
-      name = mkOption {
+      name = lib.mkOption {
         internal = true;
         default = name;
       };
 
-      ip = mkOption {
+      ip = lib.mkOption {
         default = "127.0.0.1";
         description = "Ip where rippled listens.";
-        type = types.str;
+        type = lib.types.str;
       };
 
-      port = mkOption {
+      port = lib.mkOption {
         description = "Port where rippled listens.";
-        type = types.port;
+        type = lib.types.port;
       };
 
-      protocol = mkOption {
+      protocol = lib.mkOption {
         description = "Protocols expose by rippled.";
-        type = types.listOf (types.enum ["http" "https" "ws" "wss" "peer"]);
+        type = lib.types.listOf (lib.types.enum ["http" "https" "ws" "wss" "peer"]);
       };
 
-      user = mkOption {
+      user = lib.mkOption {
         description = "When set, these credentials will be required on HTTP/S requests.";
-        type = types.str;
+        type = lib.types.str;
         default = "";
       };
 
-      password = mkOption {
+      password = lib.mkOption {
         description = "When set, these credentials will be required on HTTP/S requests.";
-        type = types.str;
+        type = lib.types.str;
         default = "";
       };
 
-      admin = mkOption {
+      admin = lib.mkOption {
         description = "A comma-separated list of admin IP addresses.";
-        type = types.listOf types.str;
+        type = lib.types.listOf lib.types.str;
         default = ["127.0.0.1"];
       };
 
       ssl = {
-        key = mkOption {
+        key = lib.mkOption {
           description = ''
             Specifies the filename holding the SSL key in PEM format.
           '';
           default = null;
-          type = types.nullOr types.path;
+          type = lib.types.nullOr lib.types.path;
         };
 
-        cert = mkOption {
+        cert = lib.mkOption {
           description = ''
             Specifies the path to the SSL certificate file in PEM format.
             This is not needed if the chain includes it.
           '';
           default = null;
-          type = types.nullOr types.path;
+          type = lib.types.nullOr lib.types.path;
         };
 
-        chain = mkOption {
+        chain = lib.mkOption {
           description = ''
             If you need a certificate chain, specify the path to the
             certificate chain here. The chain may include the end certificate.
           '';
           default = null;
-          type = types.nullOr types.path;
+          type = lib.types.nullOr lib.types.path;
         };
       };
     };
@@ -156,44 +153,44 @@ let
 
   dbOptions = {
     options = {
-      type = mkOption {
+      type = lib.mkOption {
         description = "Rippled database type.";
-        type = types.enum ["rocksdb" "nudb"];
+        type = lib.types.enum ["rocksdb" "nudb"];
         default = "rocksdb";
       };
 
-      path = mkOption {
+      path = lib.mkOption {
         description = "Location to store the database.";
-        type = types.path;
+        type = lib.types.path;
         default = cfg.databasePath;
-        defaultText = literalExpression "config.${opt.databasePath}";
+        defaultText = lib.literalExpression "config.${opt.databasePath}";
       };
 
-      compression = mkOption {
+      compression = lib.mkOption {
         description = "Whether to enable snappy compression.";
-        type = types.nullOr types.bool;
+        type = lib.types.nullOr lib.types.bool;
         default = null;
       };
 
-      onlineDelete = mkOption {
+      onlineDelete = lib.mkOption {
         description = "Enable automatic purging of older ledger information.";
-        type = types.nullOr (types.addCheck types.int (v: v > 256));
+        type = lib.types.nullOr (lib.types.addCheck lib.types.int (v: v > 256));
         default = cfg.ledgerHistory;
-        defaultText = literalExpression "config.${opt.ledgerHistory}";
+        defaultText = lib.literalExpression "config.${opt.ledgerHistory}";
       };
 
-      advisoryDelete = mkOption {
+      advisoryDelete = lib.mkOption {
         description = ''
           If set, then require administrative RPC call "can_delete"
           to enable online deletion of ledger records.
         '';
-        type = types.nullOr types.bool;
+        type = lib.types.nullOr lib.types.bool;
         default = null;
       };
 
-      extraOpts = mkOption {
+      extraOpts = lib.mkOption {
         description = "Extra database options.";
-        type = types.lines;
+        type = lib.types.lines;
         default = "";
       };
     };
@@ -207,13 +204,13 @@ in
 
   options = {
     services.rippled = {
-      enable = mkEnableOption "rippled, a decentralized cryptocurrency blockchain daemon implementing the XRP Ledger protocol in C++";
+      enable = lib.mkEnableOption "rippled, a decentralized cryptocurrency blockchain daemon implementing the XRP Ledger protocol in C++";
 
-      package = mkPackageOption pkgs "rippled" { };
+      package = lib.mkPackageOption pkgs "rippled" { };
 
-      ports = mkOption {
+      ports = lib.mkOption {
         description = "Ports exposed by rippled";
-        type = with types; attrsOf (submodule portOptions);
+        type = with lib.types; attrsOf (submodule portOptions);
         default = {
           rpc = {
             port = 5005;
@@ -235,9 +232,9 @@ in
         };
       };
 
-      nodeDb = mkOption {
+      nodeDb = lib.mkOption {
         description = "Rippled main database options.";
-        type = with types; nullOr (submodule dbOptions);
+        type = with lib.types; nullOr (submodule dbOptions);
         default = {
           type = "rocksdb";
           extraOpts = ''
@@ -250,28 +247,28 @@ in
         };
       };
 
-      tempDb = mkOption {
+      tempDb = lib.mkOption {
         description = "Rippled temporary database options.";
-        type = with types; nullOr (submodule dbOptions);
+        type = with lib.types; nullOr (submodule dbOptions);
         default = null;
       };
 
-      importDb = mkOption {
+      importDb = lib.mkOption {
         description = "Settings for performing a one-time import.";
-        type = with types; nullOr (submodule dbOptions);
+        type = with lib.types; nullOr (submodule dbOptions);
         default = null;
       };
 
-      nodeSize = mkOption {
+      nodeSize = lib.mkOption {
         description = ''
           Rippled size of the node you are running.
           "tiny", "small", "medium", "large", and "huge"
         '';
-        type = types.enum ["tiny" "small" "medium" "large" "huge"];
+        type = lib.types.enum ["tiny" "small" "medium" "large" "huge"];
         default = "small";
       };
 
-      ips = mkOption {
+      ips = lib.mkOption {
         description = ''
           List of hostnames or ips where the Ripple protocol is served.
           For a starter list, you can either copy entries from:
@@ -282,11 +279,11 @@ in
           address. By convention, if known, IPs are listed in from most
           to least trusted.
         '';
-        type = types.listOf types.str;
+        type = lib.types.listOf lib.types.str;
         default = ["r.ripple.com 51235"];
       };
 
-      ipsFixed = mkOption {
+      ipsFixed = lib.mkOption {
         description = ''
           List of IP addresses or hostnames to which rippled should always
           attempt to maintain peer connections with. This is useful for
@@ -296,16 +293,16 @@ in
 
           A port may optionally be specified after adding a space to the address
         '';
-        type = types.listOf types.str;
+        type = lib.types.listOf lib.types.str;
         default = [];
       };
 
-      validators = mkOption {
+      validators = lib.mkOption {
         description = ''
           List of nodes to always accept as validators. Nodes are specified by domain
           or public key.
         '';
-        type = types.listOf types.str;
+        type = lib.types.listOf lib.types.str;
         default = [
           "n949f75evCHwgyP4fPVgaHqNHxUVN15PsJEZ3B3HnXPcPjcZAoy7  RL1"
           "n9MD5h24qrQqiyBC8aeqqCWvpiBiYQ3jxSr91uiDvmrkyHRdYLUj  RL2"
@@ -315,46 +312,46 @@ in
         ];
       };
 
-      databasePath = mkOption {
+      databasePath = lib.mkOption {
         description = ''
           Path to the ripple database.
         '';
-        type = types.path;
+        type = lib.types.path;
         default = "/var/lib/rippled";
       };
 
-      validationQuorum = mkOption {
+      validationQuorum = lib.mkOption {
         description = ''
           The minimum number of trusted validations a ledger must have before
           the server considers it fully validated.
         '';
-        type = types.int;
+        type = lib.types.int;
         default = 3;
       };
 
-      ledgerHistory = mkOption {
+      ledgerHistory = lib.mkOption {
         description = ''
           The number of past ledgers to acquire on server startup and the minimum
           to maintain while running.
         '';
-        type = types.either types.int (types.enum ["full"]);
+        type = lib.types.either lib.types.int (lib.types.enum ["full"]);
         default = 1296000; # 1 month
       };
 
-      fetchDepth = mkOption {
+      fetchDepth = lib.mkOption {
         description = ''
           The number of past ledgers to serve to other peers that request historical
           ledger data (or "full" for no limit).
         '';
-        type = types.either types.int (types.enum ["full"]);
+        type = lib.types.either lib.types.int (lib.types.enum ["full"]);
         default = "full";
       };
 
-      sntpServers = mkOption {
+      sntpServers = lib.mkOption {
         description = ''
           IP address or domain of NTP servers to use for time synchronization.;
         '';
-        type = types.listOf types.str;
+        type = lib.types.listOf lib.types.str;
         default = [
           "time.windows.com"
           "time.apple.com"
@@ -363,40 +360,40 @@ in
         ];
       };
 
-      logLevel = mkOption {
+      logLevel = lib.mkOption {
         description = "Logging verbosity.";
-        type = types.enum ["debug" "error" "info"];
+        type = lib.types.enum ["debug" "error" "info"];
         default = "error";
       };
 
       statsd = {
-        enable = mkEnableOption "statsd monitoring for rippled";
+        enable = lib.mkEnableOption "statsd monitoring for rippled";
 
-        address = mkOption {
+        address = lib.mkOption {
           description = "The UDP address and port of the listening StatsD server.";
           default = "127.0.0.1:8125";
-          type = types.str;
+          type = lib.types.str;
         };
 
-        prefix = mkOption {
+        prefix = lib.mkOption {
           description = "A string prepended to each collected metric.";
           default = "";
-          type = types.str;
+          type = lib.types.str;
         };
       };
 
-      extraConfig = mkOption {
+      extraConfig = lib.mkOption {
         default = "";
-        type = types.lines;
+        type = lib.types.lines;
         description = ''
           Extra lines to be added verbatim to the rippled.cfg configuration file.
         '';
       };
 
-      config = mkOption {
+      config = lib.mkOption {
         internal = true;
         default = pkgs.writeText "rippled.conf" rippledCfg;
-        defaultText = literalMD "generated config file";
+        defaultText = lib.literalMD "generated config file";
       };
     };
   };
@@ -404,7 +401,7 @@ in
 
   ###### implementation
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
 
     users.users.rippled = {
         description = "Ripple server user";
