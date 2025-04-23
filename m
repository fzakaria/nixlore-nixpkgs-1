From: "Robert Rose" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/rke2: add option to automatically import container images
Date: Wed, 23 Apr 2025 09:29:42 +0000
Message-ID: <401080.patch.4cfcb3bcdbe3@nixpkgs.nixlore.dev>
In-Reply-To: <401080@nixpkgs.nixlore.dev>
References: <401080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401080/commits/4cfcb3bcdbe30bcefba06fda715df25f0ea837f1
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The option takes a list of derivation that provide container images and
configures the node so that RKE2 imports all listed container images
during startup.

https://docs.rke2.io/install/airgap#tarball-method
---
 .../modules/services/cluster/rke2/default.nix | 33 ++++++++++++++++-
 nixos/tests/rke2/multi-node.nix               | 36 ++++++-------------
 nixos/tests/rke2/single-node.nix              | 18 +++-------
 3 files changed, 47 insertions(+), 40 deletions(-)

diff --git a/nixos/modules/services/cluster/rke2/default.nix b/nixos/modules/services/cluster/rke2/default.nix
index ecf2f09c7d81..e2837927fec8 100644
--- a/nixos/modules/services/cluster/rke2/default.nix
+++ b/nixos/modules/services/cluster/rke2/default.nix
@@ -7,6 +7,7 @@
 let
   cfg = config.services.rke2;
   manifestDir = "/var/lib/rancher/rke2/server/manifests";
+  imageDir = "/var/lib/rancher/rke2/agent/images";
   # Manifests need a json suffix to be respected by rke2
   mkManifestTarget = name: if (lib.hasSuffix ".json" name) then name else name + ".json";
 
@@ -369,6 +370,28 @@ in
         for further information.
       '';
     };
+
+    images = lib.mkOption {
+      type = with lib.types; listOf package;
+      default = [ ];
+      example = lib.literalExpression ''
+        [
+          (pkgs.dockerTools.pullImage {
+            imageName = "nginx";
+            imageDigest = "sha256:4ff102c5d78d254a6f0da062b3cf39eaf07f01eec0927fd21e219d0af8bc0591";
+            hash = "sha256-Fh9hWQWgY4g+Cu/0iER4cXAMvCc0JNiDwGCPa+V/FvA=";
+            finalImageTag = "1.27.4-alpine";
+          })
+
+          config.services.rke2.package.images-core-linux-amd64-tar-zst
+          config.services.rke2.package.images-canal-linux-amd64-tar-zst
+        ]
+      '';
+      description = ''
+        List of derivations that provide container images. All images are automatically imported
+        by RKE2 during startup.
+      '';
+    };
   };
 
   config = lib.mkIf cfg.enable {
@@ -425,8 +448,16 @@ in
             "L+".argument = "${manifest.source}";
           };
         };
+        # Make a systemd-tmpfiles rule to link a container image derivation
+        mkImageRule = image: {
+          name = "${imageDir}/${image.name}";
+          value = {
+            "L+".argument = "${image}";
+          };
+        };
       in
-      (lib.mapAttrs' (_: v: mkManifestRule v) enabledManifests);
+      (lib.mapAttrs' (_: v: mkManifestRule v) enabledManifests)
+      // (builtins.listToAttrs (map mkImageRule cfg.images));
 
     systemd.services."rke2-${cfg.role}" = {
       description = "Rancher Kubernetes Engine v2";
diff --git a/nixos/tests/rke2/multi-node.nix b/nixos/tests/rke2/multi-node.nix
index b7a4e76a5363..ee394c07f828 100644
--- a/nixos/tests/rke2/multi-node.nix
+++ b/nixos/tests/rke2/multi-node.nix
@@ -60,19 +60,6 @@ import ../make-test-python.nix (
           ...
         }:
         {
-          # Setup image archives to be imported by rke2
-          systemd.tmpfiles.settings."10-rke2" = {
-            "/var/lib/rancher/rke2/agent/images/rke2-images-core.tar.zst" = {
-              "L+".argument = "${coreImages}";
-            };
-            "/var/lib/rancher/rke2/agent/images/rke2-images-canal.tar.zst" = {
-              "L+".argument = "${canalImages}";
-            };
-            "/var/lib/rancher/rke2/agent/images/hello.tar.zst" = {
-              "L+".argument = "${helloImage}";
-            };
-          };
-
           # Canal CNI with VXLAN
           networking.firewall.allowedUDPPorts = [ 8472 ];
           networking.firewall.allowedTCPPorts = [
@@ -105,6 +92,11 @@ import ../make-test-python.nix (
               "rke2-snapshot-controller-crd"
               "rke2-snapshot-validation-webhook"
             ];
+            images = [
+              coreImages
+              canalImages
+              helloImage
+            ];
             manifests = {
               canal-config.content = canalConfig;
               # A daemonset that responds 'hello' on port 8000
@@ -146,19 +138,6 @@ import ../make-test-python.nix (
           ...
         }:
         {
-          # Setup image archives to be imported by rke2
-          systemd.tmpfiles.settings."10-rke2" = {
-            "/var/lib/rancher/rke2/agent/images/rke2-images-core.linux-amd64.tar.zst" = {
-              "L+".argument = "${coreImages}";
-            };
-            "/var/lib/rancher/rke2/agent/images/rke2-images-canal.linux-amd64.tar.zst" = {
-              "L+".argument = "${canalImages}";
-            };
-            "/var/lib/rancher/rke2/agent/images/hello.tar.zst" = {
-              "L+".argument = "${helloImage}";
-            };
-          };
-
           # Canal CNI health checks
           networking.firewall.allowedTCPPorts = [ 9099 ];
           # Canal CNI with VXLAN
@@ -176,6 +155,11 @@ import ../make-test-python.nix (
             serverAddr = "https://${nodes.server.networking.primaryIPAddress}:9345";
             nodeIP = config.networking.primaryIPAddress;
             manifests.canal-config.content = canalConfig;
+            images = [
+              coreImages
+              canalImages
+              helloImage
+            ];
           };
         };
     };
diff --git a/nixos/tests/rke2/single-node.nix b/nixos/tests/rke2/single-node.nix
index b88392637552..e19cccf5acc0 100644
--- a/nixos/tests/rke2/single-node.nix
+++ b/nixos/tests/rke2/single-node.nix
@@ -45,19 +45,6 @@ import ../make-test-python.nix (
         ...
       }:
       {
-        # Setup image archives to be imported by rke2
-        systemd.tmpfiles.settings."10-rke2" = {
-          "/var/lib/rancher/rke2/agent/images/rke2-images-core.tar.zst" = {
-            "L+".argument = "${coreImages}";
-          };
-          "/var/lib/rancher/rke2/agent/images/rke2-images-canal.tar.zst" = {
-            "L+".argument = "${canalImages}";
-          };
-          "/var/lib/rancher/rke2/agent/images/hello.tar.zst" = {
-            "L+".argument = "${helloImage}";
-          };
-        };
-
         # RKE2 needs more resources than the default
         virtualisation.cores = 4;
         virtualisation.memorySize = 4096;
@@ -78,6 +65,11 @@ import ../make-test-python.nix (
             "rke2-snapshot-controller-crd"
             "rke2-snapshot-validation-webhook"
           ];
+          images = [
+            coreImages
+            canalImages
+            helloImage
+          ];
           manifests = {
             test-job.content = {
               apiVersion = "batch/v1";
