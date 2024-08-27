From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/56] nixos/services.kubernetes.pki: remove `with lib;`
Date: Tue, 27 Aug 2024 19:58:20 +0000
Message-ID: <337780.patch.ca65d76b95e2@nixpkgs.nixlore.dev>
In-Reply-To: <337780@nixpkgs.nixlore.dev>
References: <337780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337780/commits/ca65d76b95e234119fbffed308e24623855e3ee6
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/cluster/kubernetes/pki.nix       | 71 +++++++++----------
 1 file changed, 34 insertions(+), 37 deletions(-)

diff --git a/nixos/modules/services/cluster/kubernetes/pki.nix b/nixos/modules/services/cluster/kubernetes/pki.nix
index e4f8cf44e703..db1a42a6dd70 100644
--- a/nixos/modules/services/cluster/kubernetes/pki.nix
+++ b/nixos/modules/services/cluster/kubernetes/pki.nix
@@ -4,9 +4,6 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
   top = config.services.kubernetes;
   cfg = top.pki;
@@ -17,7 +14,7 @@ let
         algo = "rsa";
         size = 2048;
       };
-      names = singleton cfg.caSpec;
+      names = lib.singleton cfg.caSpec;
     }
   );
 
@@ -51,15 +48,15 @@ in
   ###### interface
   options.services.kubernetes.pki = with lib.types; {
 
-    enable = mkEnableOption "easyCert issuer service";
+    enable = lib.mkEnableOption "easyCert issuer service";
 
-    certs = mkOption {
+    certs = lib.mkOption {
       description = "List of certificate specs to feed to cert generator.";
       default = { };
       type = attrs;
     };
 
-    genCfsslCACert = mkOption {
+    genCfsslCACert = lib.mkOption {
       description = ''
         Whether to automatically generate cfssl CA certificate and key,
         if they don't exist.
@@ -68,7 +65,7 @@ in
       type = bool;
     };
 
-    genCfsslAPICerts = mkOption {
+    genCfsslAPICerts = lib.mkOption {
       description = ''
         Whether to automatically generate cfssl API webserver TLS cert and key,
         if they don't exist.
@@ -77,7 +74,7 @@ in
       type = bool;
     };
 
-    cfsslAPIExtraSANs = mkOption {
+    cfsslAPIExtraSANs = lib.mkOption {
       description = ''
         Extra x509 Subject Alternative Names to be added to the cfssl API webserver TLS cert.
       '';
@@ -86,7 +83,7 @@ in
       type = listOf str;
     };
 
-    genCfsslAPIToken = mkOption {
+    genCfsslAPIToken = lib.mkOption {
       description = ''
         Whether to automatically generate cfssl API-token secret,
         if they doesn't exist.
@@ -95,24 +92,24 @@ in
       type = bool;
     };
 
-    pkiTrustOnBootstrap = mkOption {
+    pkiTrustOnBootstrap = lib.mkOption {
       description = "Whether to always trust remote cfssl server upon initial PKI bootstrap.";
       default = true;
       type = bool;
     };
 
-    caCertPathPrefix = mkOption {
+    caCertPathPrefix = lib.mkOption {
       description = ''
         Path-prefrix for the CA-certificate to be used for cfssl signing.
         Suffixes ".pem" and "-key.pem" will be automatically appended for
         the public and private keys respectively.
       '';
       default = "${config.services.cfssl.dataDir}/ca";
-      defaultText = literalExpression ''"''${config.services.cfssl.dataDir}/ca"'';
+      defaultText = lib.literalExpression ''"''${config.services.cfssl.dataDir}/ca"'';
       type = str;
     };
 
-    caSpec = mkOption {
+    caSpec = lib.mkOption {
       description = "Certificate specification for the auto-generated CAcert.";
       default = {
         CN = "kubernetes-cluster-ca";
@@ -123,7 +120,7 @@ in
       type = attrs;
     };
 
-    etcClusterAdminKubeconfig = mkOption {
+    etcClusterAdminKubeconfig = lib.mkOption {
       description = ''
         Symlink a kubeconfig with cluster-admin privileges to environment path
         (/etc/\<path\>).
@@ -135,7 +132,7 @@ in
   };
 
   ###### implementation
-  config = mkIf cfg.enable (
+  config = lib.mkIf cfg.enable (
     let
       cfsslCertPathPrefix = "${config.services.cfssl.dataDir}/cfssl";
       cfsslCert = "${cfsslCertPathPrefix}.pem";
@@ -143,7 +140,7 @@ in
     in
     {
 
-      services.cfssl = mkIf (top.apiserver.enable) {
+      services.cfssl = lib.mkIf (top.apiserver.enable) {
         enable = true;
         address = "0.0.0.0";
         tlsCert = cfsslCert;
@@ -203,7 +200,7 @@ in
         description = "Kubernetes certmgr bootstrapper";
         wantedBy = [ "certmgr.service" ];
         after = [ "cfssl.target" ];
-        script = concatStringsSep "\n" [
+        script = lib.concatStringsSep "\n" [
           ''
             set -e
 
@@ -219,7 +216,7 @@ in
               install -m 600 /dev/null "${certmgrAPITokenPath}"
             fi
           ''
-          (optionalString (cfg.pkiTrustOnBootstrap) ''
+          (lib.optionalString (cfg.pkiTrustOnBootstrap) ''
             if [ ! -f "${top.caFile}" ] || [ $(cat "${top.caFile}" | wc -c) -lt 1 ]; then
               ${pkgs.curl}/bin/curl --fail-early -f -kd '{}' ${remote}/api/v1/cfssl/info | \
                 ${pkgs.cfssl}/bin/cfssljson -stdout >${top.caFile}
@@ -261,7 +258,7 @@ in
               };
             };
           in
-          mapAttrs mkSpec cfg.certs;
+          lib.mapAttrs mkSpec cfg.certs;
       };
 
       #TODO: Get rid of kube-addon-manager in the future for the following reasons
@@ -269,7 +266,7 @@ in
       # - it assumes that it is clusterAdmin or can gain clusterAdmin rights through serviceAccount
       # - it is designed to be used with k8s system components only
       # - it would be better with a more Nix-oriented way of managing addons
-      systemd.services.kube-addon-manager = mkIf top.addonManager.enable (mkMerge [
+      systemd.services.kube-addon-manager = lib.mkIf top.addonManager.enable (lib.mkMerge [
         {
           environment.KUBECONFIG =
             with cfg.certs.addonManager;
@@ -280,7 +277,7 @@ in
             };
         }
 
-        (optionalAttrs (top.addonManager.bootstrapAddons != { }) {
+        (lib.optionalAttrs (top.addonManager.bootstrapAddons != { }) {
           serviceConfig.PermissionsStartOnly = true;
           preStart =
             with pkgs;
@@ -296,11 +293,11 @@ in
         })
       ]);
 
-      environment.etc.${cfg.etcClusterAdminKubeconfig}.source = mkIf (
+      environment.etc.${cfg.etcClusterAdminKubeconfig}.source = lib.mkIf (
         cfg.etcClusterAdminKubeconfig != null
       ) clusterAdminKubeconfig;
 
-      environment.systemPackages = mkIf (top.kubelet.enable || top.proxy.enable) [
+      environment.systemPackages = lib.mkIf (top.kubelet.enable || top.proxy.enable) [
         (pkgs.writeScriptBin "nixos-kubernetes-node-join" ''
           set -e
           exec 1>&2
@@ -331,19 +328,19 @@ in
 
           echo "Waiting for certs to appear..." >&1
 
-          ${optionalString top.kubelet.enable ''
+          ${lib.optionalString top.kubelet.enable ''
             while [ ! -f ${cfg.certs.kubelet.cert} ]; do sleep 1; done
             echo "Restarting kubelet..." >&1
             systemctl restart kubelet
           ''}
 
-          ${optionalString top.proxy.enable ''
+          ${lib.optionalString top.proxy.enable ''
             while [ ! -f ${cfg.certs.kubeProxyClient.cert} ]; do sleep 1; done
             echo "Restarting kube-proxy..." >&1
             systemctl restart kube-proxy
           ''}
 
-          ${optionalString top.flannel.enable ''
+          ${lib.optionalString top.flannel.enable ''
             while [ ! -f ${cfg.certs.flannelClient.cert} ]; do sleep 1; done
             echo "Restarting flannel..." >&1
             systemctl restart flannel
@@ -365,7 +362,7 @@ in
         keyFile = mkDefault key;
         trustedCaFile = mkDefault caCert;
       };
-      networking.extraHosts = mkIf (config.services.etcd.enable) ''
+      networking.extraHosts = lib.mkIf (config.services.etcd.enable) ''
         127.0.0.1 etcd.${top.addons.dns.clusterDomain} etcd.local
       '';
 
@@ -379,7 +376,7 @@ in
 
       services.kubernetes = {
 
-        apiserver = mkIf top.apiserver.enable (
+        apiserver = lib.mkIf top.apiserver.enable (
           with cfg.certs.apiServer;
           {
             etcd = with cfg.certs.apiserverEtcdClient; {
@@ -400,30 +397,30 @@ in
             proxyClientKeyFile = mkDefault cfg.certs.apiserverProxyClient.key;
           }
         );
-        controllerManager = mkIf top.controllerManager.enable {
-          serviceAccountKeyFile = mkDefault cfg.certs.serviceAccount.key;
+        controllerManager = lib.mkIf top.controllerManager.enable {
+          serviceAccountKeyFile = lib.mkDefault cfg.certs.serviceAccount.key;
           rootCaFile = cfg.certs.controllerManagerClient.caCert;
           kubeconfig = with cfg.certs.controllerManagerClient; {
             certFile = mkDefault cert;
             keyFile = mkDefault key;
           };
         };
-        scheduler = mkIf top.scheduler.enable {
+        scheduler = lib.mkIf top.scheduler.enable {
           kubeconfig = with cfg.certs.schedulerClient; {
             certFile = mkDefault cert;
             keyFile = mkDefault key;
           };
         };
-        kubelet = mkIf top.kubelet.enable {
-          clientCaFile = mkDefault cfg.certs.kubelet.caCert;
-          tlsCertFile = mkDefault cfg.certs.kubelet.cert;
-          tlsKeyFile = mkDefault cfg.certs.kubelet.key;
+        kubelet = lib.mkIf top.kubelet.enable {
+          clientCaFile = lib.mkDefault cfg.certs.kubelet.caCert;
+          tlsCertFile = lib.mkDefault cfg.certs.kubelet.cert;
+          tlsKeyFile = lib.mkDefault cfg.certs.kubelet.key;
           kubeconfig = with cfg.certs.kubeletClient; {
             certFile = mkDefault cert;
             keyFile = mkDefault key;
           };
         };
-        proxy = mkIf top.proxy.enable {
+        proxy = lib.mkIf top.proxy.enable {
           kubeconfig = with cfg.certs.kubeProxyClient; {
             certFile = mkDefault cert;
             keyFile = mkDefault key;
