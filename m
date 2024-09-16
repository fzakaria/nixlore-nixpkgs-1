From: "Tristan Gosselin-Hane" <starcraft66@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/kubernetes: Add authz and authn kubeconfigs to control-plane
Date: Mon, 16 Sep 2024 21:25:55 +0000
Message-ID: <342403.patch.0dad492d2147@nixpkgs.nixlore.dev>
In-Reply-To: <342403@nixpkgs.nixlore.dev>
References: <342403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342403/commits/0dad492d214727fd083aa9907dc2f1ce5832e2c4
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2411.section.md     |  2 ++
 .../cluster/kubernetes/controller-manager.nix         |  8 +++++++-
 nixos/modules/services/cluster/kubernetes/default.nix | 11 ++++++-----
 nixos/modules/services/cluster/kubernetes/kubelet.nix |  2 +-
 nixos/modules/services/cluster/kubernetes/proxy.nix   |  2 +-
 .../modules/services/cluster/kubernetes/scheduler.nix |  8 +++++++-
 6 files changed, 24 insertions(+), 9 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index ab951ddb3c25..64d9f766dff3 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -478,6 +478,8 @@
 
 - The kubelet configuration file can now be amended with arbitrary additional content using the `services.kubernetes.kubelet.extraConfig` option.
 
+- Kubernetes' kube-controller-manager and kube-scheduler now gained the ability to set authorization and authentication kubeconfigs. These default to the components' standard kubeconfig and can be set to an alternate kubeconfig if desired using `services.kubernetes.kube-controller-manager.authorizationKubeconfig`, `services.kubernetes.kube-controller-manager.authenticationKubeconfig`, `services.kubernetes.kube-scheduler.authorizationKubeconfig`, and `services.kubernetes.kube-scheduler.authenticationKubeconfig`.
+
 - To facilitate dependency injection, the `imgui` package now builds a static archive using vcpkg' CMake rules.
   The derivation now installs "impl" headers selectively instead of by a wildcard.
   Use `imgui.src` if you just want to access the unpacked sources.
diff --git a/nixos/modules/services/cluster/kubernetes/controller-manager.nix b/nixos/modules/services/cluster/kubernetes/controller-manager.nix
index b427de22bf89..b7a50c263411 100644
--- a/nixos/modules/services/cluster/kubernetes/controller-manager.nix
+++ b/nixos/modules/services/cluster/kubernetes/controller-manager.nix
@@ -50,7 +50,11 @@ in
       type = attrsOf bool;
     };
 
-    kubeconfig = top.lib.mkKubeConfigOptions "Kubernetes controller manager";
+    kubeconfig = top.lib.mkKubeConfigOptions "Kubernetes scheduler" null;
+
+    authorizationKubeconfig = top.lib.mkKubeConfigOptions "Kubernetes scheduler authorization" cfg.kubeconfig;
+
+    authenticationKubeconfig = top.lib.mkKubeConfigOptions "Kubernetes scheduler authentication" cfg.kubeconfig;
 
     leaderElect = mkOption {
       description = "Whether to start leader election before executing main loop.";
@@ -124,6 +128,8 @@ in
           ${optionalString (cfg.featureGates != {})
             "--feature-gates=${concatStringsSep "," (builtins.attrValues (mapAttrs (n: v: "${n}=${trivial.boolToString v}") cfg.featureGates))}"} \
           --kubeconfig=${top.lib.mkKubeConfig "kube-controller-manager" cfg.kubeconfig} \
+          --authorization-kubeconfig=${top.lib.mkKubeConfig "kube-controller-manager" cfg.authorizationKubeconfig} \
+          --authentication-kubeconfig=${top.lib.mkKubeConfig "kube-controller-manager" cfg.authenticationKubeconfig} \
           --leader-elect=${boolToString cfg.leaderElect} \
           ${optionalString (cfg.rootCaFile!=null)
             "--root-ca-file=${cfg.rootCaFile}"} \
diff --git a/nixos/modules/services/cluster/kubernetes/default.nix b/nixos/modules/services/cluster/kubernetes/default.nix
index 208b2a864f02..35794392d51f 100644
--- a/nixos/modules/services/cluster/kubernetes/default.nix
+++ b/nixos/modules/services/cluster/kubernetes/default.nix
@@ -75,29 +75,30 @@ let
 
   secret = name: "${cfg.secretsPath}/${name}.pem";
 
-  mkKubeConfigOptions = prefix: {
+  mkKubeConfigOptions = prefix: follows: {
     server = mkOption {
       description = "${prefix} kube-apiserver server address.";
       type = types.str;
+      default = if follows != null then follows.server else "";
     };
 
     caFile = mkOption {
       description = "${prefix} certificate authority file used to connect to kube-apiserver.";
       type = types.nullOr types.path;
-      default = cfg.caFile;
+      default = if follows != null then follows.caFile else cfg.caFile;
       defaultText = literalExpression "config.${opt.caFile}";
     };
 
     certFile = mkOption {
       description = "${prefix} client certificate file used to connect to kube-apiserver.";
       type = types.nullOr types.path;
-      default = null;
+      default = if follows != null then follows.certFile else null;
     };
 
     keyFile = mkOption {
       description = "${prefix} client key file used to connect to kube-apiserver.";
       type = types.nullOr types.path;
-      default = null;
+      default = if follows != null then follows.keyFile else null;
     };
   };
 in {
@@ -124,7 +125,7 @@ in {
 
     package = mkPackageOption pkgs "kubernetes" { };
 
-    kubeconfig = mkKubeConfigOptions "Default kubeconfig";
+    kubeconfig = mkKubeConfigOptions "Default kubeconfig" null;
 
     apiserverAddress = mkOption {
       description = ''
diff --git a/nixos/modules/services/cluster/kubernetes/kubelet.nix b/nixos/modules/services/cluster/kubernetes/kubelet.nix
index 8fa820ac44e9..396acaade1e3 100644
--- a/nixos/modules/services/cluster/kubernetes/kubelet.nix
+++ b/nixos/modules/services/cluster/kubernetes/kubelet.nix
@@ -218,7 +218,7 @@ in
       type = str;
     };
 
-    kubeconfig = top.lib.mkKubeConfigOptions "Kubelet";
+    kubeconfig = top.lib.mkKubeConfigOptions "Kubelet" null;
 
     manifests = mkOption {
       description = "List of manifests to bootstrap with kubelet (only pods can be created as manifest entry)";
diff --git a/nixos/modules/services/cluster/kubernetes/proxy.nix b/nixos/modules/services/cluster/kubernetes/proxy.nix
index 2e3fdc87b439..7806bd707be8 100644
--- a/nixos/modules/services/cluster/kubernetes/proxy.nix
+++ b/nixos/modules/services/cluster/kubernetes/proxy.nix
@@ -43,7 +43,7 @@ in
       type = str;
     };
 
-    kubeconfig = top.lib.mkKubeConfigOptions "Kubernetes proxy";
+    kubeconfig = top.lib.mkKubeConfigOptions "Kubernetes proxy" null;
 
     verbosity = mkOption {
       description = ''
diff --git a/nixos/modules/services/cluster/kubernetes/scheduler.nix b/nixos/modules/services/cluster/kubernetes/scheduler.nix
index 6fb90469c706..a8f62583c0e8 100644
--- a/nixos/modules/services/cluster/kubernetes/scheduler.nix
+++ b/nixos/modules/services/cluster/kubernetes/scheduler.nix
@@ -32,7 +32,11 @@ in
       type = attrsOf bool;
     };
 
-    kubeconfig = top.lib.mkKubeConfigOptions "Kubernetes scheduler";
+    kubeconfig = top.lib.mkKubeConfigOptions "Kubernetes scheduler" null;
+
+    authorizationKubeconfig = top.lib.mkKubeConfigOptions "Kubernetes scheduler authorization" cfg.kubeconfig;
+
+    authenticationKubeconfig = top.lib.mkKubeConfigOptions "Kubernetes scheduler authentication" cfg.kubeconfig;
 
     leaderElect = mkOption {
       description = "Whether to start leader election before executing main loop.";
@@ -70,6 +74,8 @@ in
           ${optionalString (cfg.featureGates != {})
             "--feature-gates=${concatStringsSep "," (builtins.attrValues (mapAttrs (n: v: "${n}=${trivial.boolToString v}") cfg.featureGates))}"} \
           --kubeconfig=${top.lib.mkKubeConfig "kube-scheduler" cfg.kubeconfig} \
+          --authorization-kubeconfig=${top.lib.mkKubeConfig "kube-scheduler" cfg.authorizationKubeconfig} \
+          --authentication-kubeconfig=${top.lib.mkKubeConfig "kube-scheduler" cfg.authenticationKubeconfig} \
           --leader-elect=${boolToString cfg.leaderElect} \
           --secure-port=${toString cfg.port} \
           ${optionalString (cfg.verbosity != null) "--v=${toString cfg.verbosity}"} \
