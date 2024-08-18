From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/44] nixos/services.kubernetes.apiserver: remove `with lib;`
Date: Sun, 18 Aug 2024 17:18:10 +0000
Message-ID: <335647.patch.e75e6693b790@nixpkgs.nixlore.dev>
In-Reply-To: <335647@nixpkgs.nixlore.dev>
References: <335647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335647/commits/e75e6693b7904b42939bd06b9cf516eb824941bc
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/cluster/kubernetes/apiserver.nix | 183 +++++++++---------
 1 file changed, 90 insertions(+), 93 deletions(-)

diff --git a/nixos/modules/services/cluster/kubernetes/apiserver.nix b/nixos/modules/services/cluster/kubernetes/apiserver.nix
index 81e359e0e642..e05bcb37e819 100644
--- a/nixos/modules/services/cluster/kubernetes/apiserver.nix
+++ b/nixos/modules/services/cluster/kubernetes/apiserver.nix
@@ -1,36 +1,33 @@
   { config, lib, options, pkgs, ... }:
-
-with lib;
-
 let
   top = config.services.kubernetes;
   otop = options.services.kubernetes;
   cfg = top.apiserver;
 
-  isRBACEnabled = elem "RBAC" cfg.authorizationMode;
+  isRBACEnabled = lib.elem "RBAC" cfg.authorizationMode;
 
-  apiserverServiceIP = (concatStringsSep "." (
-    take 3 (splitString "." cfg.serviceClusterIpRange
+  apiserverServiceIP = (lib.concatStringsSep "." (
+    lib.take 3 (lib.splitString "." cfg.serviceClusterIpRange
   )) + ".1");
 in
 {
 
   imports = [
-    (mkRenamedOptionModule [ "services" "kubernetes" "apiserver" "admissionControl" ] [ "services" "kubernetes" "apiserver" "enableAdmissionPlugins" ])
-    (mkRenamedOptionModule [ "services" "kubernetes" "apiserver" "address" ] ["services" "kubernetes" "apiserver" "bindAddress"])
-    (mkRemovedOptionModule [ "services" "kubernetes" "apiserver" "insecureBindAddress" ] "")
-    (mkRemovedOptionModule [ "services" "kubernetes" "apiserver" "insecurePort" ] "")
-    (mkRemovedOptionModule [ "services" "kubernetes" "apiserver" "publicAddress" ] "")
-    (mkRenamedOptionModule [ "services" "kubernetes" "etcd" "servers" ] [ "services" "kubernetes" "apiserver" "etcd" "servers" ])
-    (mkRenamedOptionModule [ "services" "kubernetes" "etcd" "keyFile" ] [ "services" "kubernetes" "apiserver" "etcd" "keyFile" ])
-    (mkRenamedOptionModule [ "services" "kubernetes" "etcd" "certFile" ] [ "services" "kubernetes" "apiserver" "etcd" "certFile" ])
-    (mkRenamedOptionModule [ "services" "kubernetes" "etcd" "caFile" ] [ "services" "kubernetes" "apiserver" "etcd" "caFile" ])
+    (lib.mkRenamedOptionModule [ "services" "kubernetes" "apiserver" "admissionControl" ] [ "services" "kubernetes" "apiserver" "enableAdmissionPlugins" ])
+    (lib.mkRenamedOptionModule [ "services" "kubernetes" "apiserver" "address" ] ["services" "kubernetes" "apiserver" "bindAddress"])
+    (lib.mkRemovedOptionModule [ "services" "kubernetes" "apiserver" "insecureBindAddress" ] "")
+    (lib.mkRemovedOptionModule [ "services" "kubernetes" "apiserver" "insecurePort" ] "")
+    (lib.mkRemovedOptionModule [ "services" "kubernetes" "apiserver" "publicAddress" ] "")
+    (lib.mkRenamedOptionModule [ "services" "kubernetes" "etcd" "servers" ] [ "services" "kubernetes" "apiserver" "etcd" "servers" ])
+    (lib.mkRenamedOptionModule [ "services" "kubernetes" "etcd" "keyFile" ] [ "services" "kubernetes" "apiserver" "etcd" "keyFile" ])
+    (lib.mkRenamedOptionModule [ "services" "kubernetes" "etcd" "certFile" ] [ "services" "kubernetes" "apiserver" "etcd" "certFile" ])
+    (lib.mkRenamedOptionModule [ "services" "kubernetes" "etcd" "caFile" ] [ "services" "kubernetes" "apiserver" "etcd" "caFile" ])
   ];
 
   ###### interface
   options.services.kubernetes.apiserver = with lib.types; {
 
-    advertiseAddress = mkOption {
+    advertiseAddress = lib.mkOption {
       description = ''
         Kubernetes apiserver IP address on which to advertise the apiserver
         to members of the cluster. This address must be reachable by the rest
@@ -40,13 +37,13 @@ in
       type = nullOr str;
     };
 
-    allowPrivileged = mkOption {
+    allowPrivileged = lib.mkOption {
       description = "Whether to allow privileged containers on Kubernetes.";
       default = false;
       type = bool;
     };
 
-    authorizationMode = mkOption {
+    authorizationMode = lib.mkOption {
       description = ''
         Kubernetes apiserver authorization mode (AlwaysAllow/AlwaysDeny/ABAC/Webhook/RBAC/Node). See
         <https://kubernetes.io/docs/reference/access-authn-authz/authorization/>
@@ -55,7 +52,7 @@ in
       type = listOf (enum ["AlwaysAllow" "AlwaysDeny" "ABAC" "Webhook" "RBAC" "Node"]);
     };
 
-    authorizationPolicy = mkOption {
+    authorizationPolicy = lib.mkOption {
       description = ''
         Kubernetes apiserver authorization policy file. See
         <https://kubernetes.io/docs/reference/access-authn-authz/authorization/>
@@ -64,7 +61,7 @@ in
       type = listOf attrs;
     };
 
-    basicAuthFile = mkOption {
+    basicAuthFile = lib.mkOption {
       description = ''
         Kubernetes apiserver basic authentication file. See
         <https://kubernetes.io/docs/reference/access-authn-authz/authentication>
@@ -73,7 +70,7 @@ in
       type = nullOr path;
     };
 
-    bindAddress = mkOption {
+    bindAddress = lib.mkOption {
       description = ''
         The IP address on which to listen for the --secure-port port.
         The associated interface(s) must be reachable by the rest
@@ -83,14 +80,14 @@ in
       type = str;
     };
 
-    clientCaFile = mkOption {
+    clientCaFile = lib.mkOption {
       description = "Kubernetes apiserver CA file for client auth.";
       default = top.caFile;
-      defaultText = literalExpression "config.${otop.caFile}";
+      defaultText = lib.literalExpression "config.${otop.caFile}";
       type = nullOr path;
     };
 
-    disableAdmissionPlugins = mkOption {
+    disableAdmissionPlugins = lib.mkOption {
       description = ''
         Kubernetes admission control plugins to disable. See
         <https://kubernetes.io/docs/admin/admission-controllers/>
@@ -99,9 +96,9 @@ in
       type = listOf str;
     };
 
-    enable = mkEnableOption "Kubernetes apiserver";
+    enable = lib.mkEnableOption "Kubernetes apiserver";
 
-    enableAdmissionPlugins = mkOption {
+    enableAdmissionPlugins = lib.mkOption {
       description = ''
         Kubernetes admission control plugins to enable. See
         <https://kubernetes.io/docs/admin/admission-controllers/>
@@ -120,89 +117,89 @@ in
     };
 
     etcd = {
-      servers = mkOption {
+      servers = lib.mkOption {
         description = "List of etcd servers.";
         default = ["http://127.0.0.1:2379"];
         type = types.listOf types.str;
       };
 
-      keyFile = mkOption {
+      keyFile = lib.mkOption {
         description = "Etcd key file.";
         default = null;
         type = types.nullOr types.path;
       };
 
-      certFile = mkOption {
+      certFile = lib.mkOption {
         description = "Etcd cert file.";
         default = null;
         type = types.nullOr types.path;
       };
 
-      caFile = mkOption {
+      caFile = lib.mkOption {
         description = "Etcd ca file.";
         default = top.caFile;
-        defaultText = literalExpression "config.${otop.caFile}";
+        defaultText = lib.literalExpression "config.${otop.caFile}";
         type = types.nullOr types.path;
       };
     };
 
-    extraOpts = mkOption {
+    extraOpts = lib.mkOption {
       description = "Kubernetes apiserver extra command line options.";
       default = "";
       type = separatedString " ";
     };
 
-    extraSANs = mkOption {
+    extraSANs = lib.mkOption {
       description = "Extra x509 Subject Alternative Names to be added to the kubernetes apiserver tls cert.";
       default = [];
       type = listOf str;
     };
 
-    featureGates = mkOption {
+    featureGates = lib.mkOption {
       description = "Attribute set of feature gates.";
       default = top.featureGates;
-      defaultText = literalExpression "config.${otop.featureGates}";
+      defaultText = lib.literalExpression "config.${otop.featureGates}";
       type = attrsOf bool;
     };
 
-    kubeletClientCaFile = mkOption {
+    kubeletClientCaFile = lib.mkOption {
       description = "Path to a cert file for connecting to kubelet.";
       default = top.caFile;
-      defaultText = literalExpression "config.${otop.caFile}";
+      defaultText = lib.literalExpression "config.${otop.caFile}";
       type = nullOr path;
     };
 
-    kubeletClientCertFile = mkOption {
+    kubeletClientCertFile = lib.mkOption {
       description = "Client certificate to use for connections to kubelet.";
       default = null;
       type = nullOr path;
     };
 
-    kubeletClientKeyFile = mkOption {
+    kubeletClientKeyFile = lib.mkOption {
       description = "Key to use for connections to kubelet.";
       default = null;
       type = nullOr path;
     };
 
-    preferredAddressTypes = mkOption {
+    preferredAddressTypes = lib.mkOption {
       description = "List of the preferred NodeAddressTypes to use for kubelet connections.";
       type = nullOr str;
       default = null;
     };
 
-    proxyClientCertFile = mkOption {
+    proxyClientCertFile = lib.mkOption {
       description = "Client certificate to use for connections to proxy.";
       default = null;
       type = nullOr path;
     };
 
-    proxyClientKeyFile = mkOption {
+    proxyClientKeyFile = lib.mkOption {
       description = "Key to use for connections to proxy.";
       default = null;
       type = nullOr path;
     };
 
-    runtimeConfig = mkOption {
+    runtimeConfig = lib.mkOption {
       description = ''
         Api runtime configuration. See
         <https://kubernetes.io/docs/tasks/administer-cluster/cluster-management/>
@@ -212,7 +209,7 @@ in
       type = str;
     };
 
-    storageBackend = mkOption {
+    storageBackend = lib.mkOption {
       description = ''
         Kubernetes apiserver storage backend.
       '';
@@ -220,13 +217,13 @@ in
       type = enum ["etcd2" "etcd3"];
     };
 
-    securePort = mkOption {
+    securePort = lib.mkOption {
       description = "Kubernetes apiserver secure port.";
       default = 6443;
       type = int;
     };
 
-    apiAudiences = mkOption {
+    apiAudiences = lib.mkOption {
       description = ''
         Kubernetes apiserver ServiceAccount issuer.
       '';
@@ -234,7 +231,7 @@ in
       type = str;
     };
 
-    serviceAccountIssuer = mkOption {
+    serviceAccountIssuer = lib.mkOption {
       description = ''
         Kubernetes apiserver ServiceAccount issuer.
       '';
@@ -242,7 +239,7 @@ in
       type = str;
     };
 
-    serviceAccountSigningKeyFile = mkOption {
+    serviceAccountSigningKeyFile = lib.mkOption {
       description = ''
         Path to the file that contains the current private key of the service
         account token issuer. The issuer will sign issued ID tokens with this
@@ -251,7 +248,7 @@ in
       type = path;
     };
 
-    serviceAccountKeyFile = mkOption {
+    serviceAccountKeyFile = lib.mkOption {
       description = ''
         File containing PEM-encoded x509 RSA or ECDSA private or public keys,
         used to verify ServiceAccount tokens. The specified file can contain
@@ -262,7 +259,7 @@ in
       type = path;
     };
 
-    serviceClusterIpRange = mkOption {
+    serviceClusterIpRange = lib.mkOption {
       description = ''
         A CIDR notation IP range from which to assign service cluster IPs.
         This must not overlap with any IP ranges assigned to nodes for pods.
@@ -271,19 +268,19 @@ in
       type = str;
     };
 
-    tlsCertFile = mkOption {
+    tlsCertFile = lib.mkOption {
       description = "Kubernetes apiserver certificate file.";
       default = null;
       type = nullOr path;
     };
 
-    tlsKeyFile = mkOption {
+    tlsKeyFile = lib.mkOption {
       description = "Kubernetes apiserver private key file.";
       default = null;
       type = nullOr path;
     };
 
-    tokenAuthFile = mkOption {
+    tokenAuthFile = lib.mkOption {
       description = ''
         Kubernetes apiserver token authentication file. See
         <https://kubernetes.io/docs/reference/access-authn-authz/authentication>
@@ -292,7 +289,7 @@ in
       type = nullOr path;
     };
 
-    verbosity = mkOption {
+    verbosity = lib.mkOption {
       description = ''
         Optional glog verbosity level for logging statements. See
         <https://github.com/kubernetes/community/blob/master/contributors/devel/logging.md>
@@ -301,7 +298,7 @@ in
       type = nullOr int;
     };
 
-    webhookConfig = mkOption {
+    webhookConfig = lib.mkOption {
       description = ''
         Kubernetes apiserver Webhook config file. It uses the kubeconfig file format.
         See <https://kubernetes.io/docs/reference/access-authn-authz/webhook/>
@@ -314,9 +311,9 @@ in
 
 
   ###### implementation
-  config = mkMerge [
+  config = lib.mkMerge [
 
-    (mkIf cfg.enable {
+    (lib.mkIf cfg.enable {
         systemd.services.kube-apiserver = {
           description = "Kubernetes APIServer Service";
           wantedBy = [ "kubernetes.target" ];
@@ -324,48 +321,48 @@ in
           serviceConfig = {
             Slice = "kubernetes.slice";
             ExecStart = ''${top.package}/bin/kube-apiserver \
-              --allow-privileged=${boolToString cfg.allowPrivileged} \
-              --authorization-mode=${concatStringsSep "," cfg.authorizationMode} \
-                ${optionalString (elem "ABAC" cfg.authorizationMode)
+              --allow-privileged=${lib.boolToString cfg.allowPrivileged} \
+              --authorization-mode=${lib.concatStringsSep "," cfg.authorizationMode} \
+                ${lib.optionalString (lib.elem "ABAC" cfg.authorizationMode)
                   "--authorization-policy-file=${
                     pkgs.writeText "kube-auth-policy.jsonl"
-                    (concatMapStringsSep "\n" (l: builtins.toJSON l) cfg.authorizationPolicy)
+                    (lib.concatMapStringsSep "\n" (l: builtins.toJSON l) cfg.authorizationPolicy)
                   }"
                 } \
-                ${optionalString (elem "Webhook" cfg.authorizationMode)
+                ${lib.optionalString (lib.elem "Webhook" cfg.authorizationMode)
                   "--authorization-webhook-config-file=${cfg.webhookConfig}"
                 } \
               --bind-address=${cfg.bindAddress} \
-              ${optionalString (cfg.advertiseAddress != null)
+              ${lib.optionalString (cfg.advertiseAddress != null)
                 "--advertise-address=${cfg.advertiseAddress}"} \
-              ${optionalString (cfg.clientCaFile != null)
+              ${lib.optionalString (cfg.clientCaFile != null)
                 "--client-ca-file=${cfg.clientCaFile}"} \
-              --disable-admission-plugins=${concatStringsSep "," cfg.disableAdmissionPlugins} \
-              --enable-admission-plugins=${concatStringsSep "," cfg.enableAdmissionPlugins} \
-              --etcd-servers=${concatStringsSep "," cfg.etcd.servers} \
-              ${optionalString (cfg.etcd.caFile != null)
+              --disable-admission-plugins=${lib.concatStringsSep "," cfg.disableAdmissionPlugins} \
+              --enable-admission-plugins=${lib.concatStringsSep "," cfg.enableAdmissionPlugins} \
+              --etcd-servers=${lib.concatStringsSep "," cfg.etcd.servers} \
+              ${lib.optionalString (cfg.etcd.caFile != null)
                 "--etcd-cafile=${cfg.etcd.caFile}"} \
-              ${optionalString (cfg.etcd.certFile != null)
+              ${lib.optionalString (cfg.etcd.certFile != null)
                 "--etcd-certfile=${cfg.etcd.certFile}"} \
-              ${optionalString (cfg.etcd.keyFile != null)
+              ${lib.optionalString (cfg.etcd.keyFile != null)
                 "--etcd-keyfile=${cfg.etcd.keyFile}"} \
-              ${optionalString (cfg.featureGates != {})
-                "--feature-gates=${(concatStringsSep "," (builtins.attrValues (mapAttrs (n: v: "${n}=${trivial.boolToString v}") cfg.featureGates)))}"} \
-              ${optionalString (cfg.basicAuthFile != null)
+              ${lib.optionalString (cfg.featureGates != {})
+                "--feature-gates=${(lib.concatStringsSep "," (builtins.attrValues (lib.mapAttrs (n: v: "${n}=${lib.trivial.boolToString v}") cfg.featureGates)))}"} \
+              ${lib.optionalString (cfg.basicAuthFile != null)
                 "--basic-auth-file=${cfg.basicAuthFile}"} \
-              ${optionalString (cfg.kubeletClientCaFile != null)
+              ${lib.optionalString (cfg.kubeletClientCaFile != null)
                 "--kubelet-certificate-authority=${cfg.kubeletClientCaFile}"} \
-              ${optionalString (cfg.kubeletClientCertFile != null)
+              ${lib.optionalString (cfg.kubeletClientCertFile != null)
                 "--kubelet-client-certificate=${cfg.kubeletClientCertFile}"} \
-              ${optionalString (cfg.kubeletClientKeyFile != null)
+              ${lib.optionalString (cfg.kubeletClientKeyFile != null)
                 "--kubelet-client-key=${cfg.kubeletClientKeyFile}"} \
-              ${optionalString (cfg.preferredAddressTypes != null)
+              ${lib.optionalString (cfg.preferredAddressTypes != null)
                 "--kubelet-preferred-address-types=${cfg.preferredAddressTypes}"} \
-              ${optionalString (cfg.proxyClientCertFile != null)
+              ${lib.optionalString (cfg.proxyClientCertFile != null)
                 "--proxy-client-cert-file=${cfg.proxyClientCertFile}"} \
-              ${optionalString (cfg.proxyClientKeyFile != null)
+              ${lib.optionalString (cfg.proxyClientKeyFile != null)
                 "--proxy-client-key-file=${cfg.proxyClientKeyFile}"} \
-              ${optionalString (cfg.runtimeConfig != "")
+              ${lib.optionalString (cfg.runtimeConfig != "")
                 "--runtime-config=${cfg.runtimeConfig}"} \
               --secure-port=${toString cfg.securePort} \
               --api-audiences=${toString cfg.apiAudiences} \
@@ -374,13 +371,13 @@ in
               --service-account-key-file=${cfg.serviceAccountKeyFile} \
               --service-cluster-ip-range=${cfg.serviceClusterIpRange} \
               --storage-backend=${cfg.storageBackend} \
-              ${optionalString (cfg.tlsCertFile != null)
+              ${lib.optionalString (cfg.tlsCertFile != null)
                 "--tls-cert-file=${cfg.tlsCertFile}"} \
-              ${optionalString (cfg.tlsKeyFile != null)
+              ${lib.optionalString (cfg.tlsKeyFile != null)
                 "--tls-private-key-file=${cfg.tlsKeyFile}"} \
-              ${optionalString (cfg.tokenAuthFile != null)
+              ${lib.optionalString (cfg.tokenAuthFile != null)
                 "--token-auth-file=${cfg.tokenAuthFile}"} \
-              ${optionalString (cfg.verbosity != null) "--v=${toString cfg.verbosity}"} \
+              ${lib.optionalString (cfg.verbosity != null) "--v=${toString cfg.verbosity}"} \
               ${cfg.extraOpts}
             '';
             WorkingDirectory = top.dataDir;
@@ -397,17 +394,17 @@ in
         };
 
         services.etcd = {
-          clientCertAuth = mkDefault true;
-          peerClientCertAuth = mkDefault true;
-          listenClientUrls = mkDefault ["https://0.0.0.0:2379"];
-          listenPeerUrls = mkDefault ["https://0.0.0.0:2380"];
-          advertiseClientUrls = mkDefault ["https://${top.masterAddress}:2379"];
-          initialCluster = mkDefault ["${top.masterAddress}=https://${top.masterAddress}:2380"];
-          name = mkDefault top.masterAddress;
-          initialAdvertisePeerUrls = mkDefault ["https://${top.masterAddress}:2380"];
+          clientCertAuth = lib.mkDefault true;
+          peerClientCertAuth = lib.mkDefault true;
+          listenClientUrls = lib.mkDefault ["https://0.0.0.0:2379"];
+          listenPeerUrls = lib.mkDefault ["https://0.0.0.0:2380"];
+          advertiseClientUrls = lib.mkDefault ["https://${top.masterAddress}:2379"];
+          initialCluster = lib.mkDefault ["${top.masterAddress}=https://${top.masterAddress}:2380"];
+          name = lib.mkDefault top.masterAddress;
+          initialAdvertisePeerUrls = lib.mkDefault ["https://${top.masterAddress}:2380"];
         };
 
-        services.kubernetes.addonManager.bootstrapAddons = mkIf isRBACEnabled {
+        services.kubernetes.addonManager.bootstrapAddons = lib.mkIf isRBACEnabled {
 
           apiserver-kubelet-api-admin-crb = {
             apiVersion = "rbac.authorization.k8s.io/v1";
