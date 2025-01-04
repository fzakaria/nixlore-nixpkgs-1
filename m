From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/oci-containers: option to set the service name of a oci-container
Date: Sat, 04 Jan 2025 15:59:42 +0000
Message-ID: <370887.patch.6b580e7b5bf0@nixpkgs.nixlore.dev>
In-Reply-To: <370887@nixpkgs.nixlore.dev>
References: <370887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370887/commits/6b580e7b5bf0ce1d52683e51c43e51205c768454
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
(cherry picked from commit d01038921c03a0237a1a23cb4b7ad94ca94036a5)
---
 .../modules/virtualisation/oci-containers.nix | 34 ++++++++++++-------
 1 file changed, 22 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/virtualisation/oci-containers.nix b/nixos/modules/virtualisation/oci-containers.nix
index 161b4f6027b2..382e8ecb085a 100644
--- a/nixos/modules/virtualisation/oci-containers.nix
+++ b/nixos/modules/virtualisation/oci-containers.nix
@@ -8,7 +8,8 @@ let
   defaultBackend = options.virtualisation.oci-containers.backend.default;
 
   containerOptions =
-    { ... }: {
+    { name, ... }:
+    {
 
       options = {
 
@@ -52,6 +53,13 @@ let
           example = literalExpression "pkgs.dockerTools.streamLayeredImage {...};";
         };
 
+        serviceName = mkOption {
+          type = types.str;
+          default = "${cfg.backend}-${name}";
+          defaultText = "<backend>-<name>";
+          description = "Systemd service name that manages the container";
+        };
+
         login = {
 
           username = mkOption {
@@ -412,20 +420,22 @@ in {
 
   };
 
-  config = lib.mkIf (cfg.containers != {}) (lib.mkMerge [
-    {
-      systemd.services = mapAttrs' (n: v: nameValuePair "${cfg.backend}-${n}" (mkService n v)) cfg.containers;
+  config = lib.mkIf (cfg.containers != { }) (
+    lib.mkMerge [
+      {
+        systemd.services = mapAttrs' (n: v: nameValuePair v.serviceName (mkService n v)) cfg.containers;
+
 
-      assertions =
-        let
-          toAssertion = _: { imageFile, imageStream, ... }:
-            { assertion = imageFile == null || imageStream == null;
+        assertions =
+          let
+            toAssertion = _: { imageFile, imageStream, ... }:
+              { assertion = imageFile == null || imageStream == null;
 
-              message = "You can only define one of imageFile and imageStream";
-            };
+                message = "You can only define one of imageFile and imageStream";
+              };
 
-        in
-          lib.mapAttrsToList toAssertion cfg.containers;
+          in
+            lib.mapAttrsToList toAssertion cfg.containers;
     }
     (lib.mkIf (cfg.backend == "podman") {
       virtualisation.podman.enable = true;
