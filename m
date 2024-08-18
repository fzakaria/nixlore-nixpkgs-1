From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 037/100] nixos/services.etcd: remove `with lib;`
Date: Sun, 18 Aug 2024 15:34:49 +0000
Message-ID: <335631.patch.7d32787294f6@nixpkgs.nixlore.dev>
In-Reply-To: <335631@nixpkgs.nixlore.dev>
References: <335631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335631/commits/7d32787294f6122045e90927b804bc6cd6d3693e
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/etcd.nix | 123 +++++++++++-----------
 1 file changed, 60 insertions(+), 63 deletions(-)

diff --git a/nixos/modules/services/databases/etcd.nix b/nixos/modules/services/databases/etcd.nix
index ebc905ad08f6..b10fdb801c50 100644
--- a/nixos/modules/services/databases/etcd.nix
+++ b/nixos/modules/services/databases/etcd.nix
@@ -1,7 +1,4 @@
 { config, lib, options, pkgs, ... }:
-
-with lib;
-
 let
   cfg = config.services.etcd;
   opt = options.services.etcd;
@@ -9,98 +6,98 @@ let
 in {
 
   options.services.etcd = {
-    enable = mkOption {
+    enable = lib.mkOption {
       description = "Whether to enable etcd.";
       default = false;
-      type = types.bool;
+      type = lib.types.bool;
     };
 
-    package = mkPackageOption pkgs "etcd" { };
+    package = lib.mkPackageOption pkgs "etcd" { };
 
-    name = mkOption {
+    name = lib.mkOption {
       description = "Etcd unique node name.";
       default = config.networking.hostName;
-      defaultText = literalExpression "config.networking.hostName";
-      type = types.str;
+      defaultText = lib.literalExpression "config.networking.hostName";
+      type = lib.types.str;
     };
 
-    advertiseClientUrls = mkOption {
+    advertiseClientUrls = lib.mkOption {
       description = "Etcd list of this member's client URLs to advertise to the rest of the cluster.";
       default = cfg.listenClientUrls;
-      defaultText = literalExpression "config.${opt.listenClientUrls}";
-      type = types.listOf types.str;
+      defaultText = lib.literalExpression "config.${opt.listenClientUrls}";
+      type = lib.types.listOf lib.types.str;
     };
 
-    listenClientUrls = mkOption {
+    listenClientUrls = lib.mkOption {
       description = "Etcd list of URLs to listen on for client traffic.";
       default = ["http://127.0.0.1:2379"];
-      type = types.listOf types.str;
+      type = lib.types.listOf lib.types.str;
     };
 
-    listenPeerUrls = mkOption {
+    listenPeerUrls = lib.mkOption {
       description = "Etcd list of URLs to listen on for peer traffic.";
       default = ["http://127.0.0.1:2380"];
-      type = types.listOf types.str;
+      type = lib.types.listOf lib.types.str;
     };
 
-    initialAdvertisePeerUrls = mkOption {
+    initialAdvertisePeerUrls = lib.mkOption {
       description = "Etcd list of this member's peer URLs to advertise to rest of the cluster.";
       default = cfg.listenPeerUrls;
-      defaultText = literalExpression "config.${opt.listenPeerUrls}";
-      type = types.listOf types.str;
+      defaultText = lib.literalExpression "config.${opt.listenPeerUrls}";
+      type = lib.types.listOf lib.types.str;
     };
 
-    initialCluster = mkOption {
+    initialCluster = lib.mkOption {
       description = "Etcd initial cluster configuration for bootstrapping.";
       default = ["${cfg.name}=http://127.0.0.1:2380"];
-      defaultText = literalExpression ''["''${config.${opt.name}}=http://127.0.0.1:2380"]'';
-      type = types.listOf types.str;
+      defaultText = lib.literalExpression ''["''${config.${opt.name}}=http://127.0.0.1:2380"]'';
+      type = lib.types.listOf lib.types.str;
     };
 
-    initialClusterState = mkOption {
+    initialClusterState = lib.mkOption {
       description = "Etcd initial cluster configuration for bootstrapping.";
       default = "new";
-      type = types.enum ["new" "existing"];
+      type = lib.types.enum ["new" "existing"];
     };
 
-    initialClusterToken = mkOption {
+    initialClusterToken = lib.mkOption {
       description = "Etcd initial cluster token for etcd cluster during bootstrap.";
       default = "etcd-cluster";
-      type = types.str;
+      type = lib.types.str;
     };
 
-    discovery = mkOption {
+    discovery = lib.mkOption {
       description = "Etcd discovery url";
       default = "";
-      type = types.str;
+      type = lib.types.str;
     };
 
-    clientCertAuth = mkOption {
+    clientCertAuth = lib.mkOption {
       description = "Whether to use certs for client authentication";
       default = false;
-      type = types.bool;
+      type = lib.types.bool;
     };
 
-    trustedCaFile = mkOption {
+    trustedCaFile = lib.mkOption {
       description = "Certificate authority file to use for clients";
       default = null;
-      type = types.nullOr types.path;
+      type = lib.types.nullOr lib.types.path;
     };
 
-    certFile = mkOption {
+    certFile = lib.mkOption {
       description = "Cert file to use for clients";
       default = null;
-      type = types.nullOr types.path;
+      type = lib.types.nullOr lib.types.path;
     };
 
-    keyFile = mkOption {
+    keyFile = lib.mkOption {
       description = "Key file to use for clients";
       default = null;
-      type = types.nullOr types.path;
+      type = lib.types.nullOr lib.types.path;
     };
 
-    openFirewall = mkOption {
-      type = types.bool;
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
       default = false;
       description = ''
         Open etcd ports in the firewall.
@@ -110,41 +107,41 @@ in {
       '';
     };
 
-    peerCertFile = mkOption {
+    peerCertFile = lib.mkOption {
       description = "Cert file to use for peer to peer communication";
       default = cfg.certFile;
-      defaultText = literalExpression "config.${opt.certFile}";
-      type = types.nullOr types.path;
+      defaultText = lib.literalExpression "config.${opt.certFile}";
+      type = lib.types.nullOr lib.types.path;
     };
 
-    peerKeyFile = mkOption {
+    peerKeyFile = lib.mkOption {
       description = "Key file to use for peer to peer communication";
       default = cfg.keyFile;
-      defaultText = literalExpression "config.${opt.keyFile}";
-      type = types.nullOr types.path;
+      defaultText = lib.literalExpression "config.${opt.keyFile}";
+      type = lib.types.nullOr lib.types.path;
     };
 
-    peerTrustedCaFile = mkOption {
+    peerTrustedCaFile = lib.mkOption {
       description = "Certificate authority file to use for peer to peer communication";
       default = cfg.trustedCaFile;
-      defaultText = literalExpression "config.${opt.trustedCaFile}";
-      type = types.nullOr types.path;
+      defaultText = lib.literalExpression "config.${opt.trustedCaFile}";
+      type = lib.types.nullOr lib.types.path;
     };
 
-    peerClientCertAuth = mkOption {
+    peerClientCertAuth = lib.mkOption {
       description = "Whether to check all incoming peer requests from the cluster for valid client certificates signed by the supplied CA";
       default = false;
-      type = types.bool;
+      type = lib.types.bool;
     };
 
-    extraConf = mkOption {
+    extraConf = lib.mkOption {
       description = ''
         Etcd extra configuration. See
         <https://github.com/coreos/etcd/blob/master/Documentation/op-guide/configuration.md#configuration-flags>
       '';
-      type = types.attrsOf types.str;
+      type = lib.types.attrsOf lib.types.str;
       default = {};
-      example = literalExpression ''
+      example = lib.literalExpression ''
         {
           "CORS" = "*";
           "NAME" = "default-name";
@@ -155,14 +152,14 @@ in {
       '';
     };
 
-    dataDir = mkOption {
-      type = types.path;
+    dataDir = lib.mkOption {
+      type = lib.types.path;
       default = "/var/lib/etcd";
       description = "Etcd data directory.";
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     systemd.tmpfiles.settings."10-etcd".${cfg.dataDir}.d = {
       user = "etcd";
       mode = "0700";
@@ -176,14 +173,14 @@ in {
       wants = [ "network-online.target" ]
         ++ lib.optional config.networking.firewall.enable "firewall.service";
 
-      environment = (filterAttrs (n: v: v != null) {
+      environment = (lib.filterAttrs (n: v: v != null) {
         ETCD_NAME = cfg.name;
         ETCD_DISCOVERY = cfg.discovery;
         ETCD_DATA_DIR = cfg.dataDir;
-        ETCD_ADVERTISE_CLIENT_URLS = concatStringsSep "," cfg.advertiseClientUrls;
-        ETCD_LISTEN_CLIENT_URLS = concatStringsSep "," cfg.listenClientUrls;
-        ETCD_LISTEN_PEER_URLS = concatStringsSep "," cfg.listenPeerUrls;
-        ETCD_INITIAL_ADVERTISE_PEER_URLS = concatStringsSep "," cfg.initialAdvertisePeerUrls;
+        ETCD_ADVERTISE_CLIENT_URLS = lib.concatStringsSep "," cfg.advertiseClientUrls;
+        ETCD_LISTEN_CLIENT_URLS = lib.concatStringsSep "," cfg.listenClientUrls;
+        ETCD_LISTEN_PEER_URLS = lib.concatStringsSep "," cfg.listenPeerUrls;
+        ETCD_INITIAL_ADVERTISE_PEER_URLS = lib.concatStringsSep "," cfg.initialAdvertisePeerUrls;
         ETCD_PEER_CLIENT_CERT_AUTH = toString cfg.peerClientCertAuth;
         ETCD_PEER_TRUSTED_CA_FILE = cfg.peerTrustedCaFile;
         ETCD_PEER_CERT_FILE = cfg.peerCertFile;
@@ -192,11 +189,11 @@ in {
         ETCD_TRUSTED_CA_FILE = cfg.trustedCaFile;
         ETCD_CERT_FILE = cfg.certFile;
         ETCD_KEY_FILE = cfg.keyFile;
-      }) // (optionalAttrs (cfg.discovery == ""){
-        ETCD_INITIAL_CLUSTER = concatStringsSep "," cfg.initialCluster;
+      }) // (lib.optionalAttrs (cfg.discovery == ""){
+        ETCD_INITIAL_CLUSTER = lib.concatStringsSep "," cfg.initialCluster;
         ETCD_INITIAL_CLUSTER_STATE = cfg.initialClusterState;
         ETCD_INITIAL_CLUSTER_TOKEN = cfg.initialClusterToken;
-      }) // (mapAttrs' (n: v: nameValuePair "ETCD_${n}" v) cfg.extraConf);
+      }) // (lib.mapAttrs' (n: v: lib.nameValuePair "ETCD_${n}" v) cfg.extraConf);
 
       unitConfig = {
         Documentation = "https://github.com/coreos/etcd";
