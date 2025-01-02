From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/oci-containers: option to set the service name of a oci-container
Date: Thu, 02 Jan 2025 01:37:27 +0000
Message-ID: <370089.patch.d01038921c03@nixpkgs.nixlore.dev>
In-Reply-To: <370089@nixpkgs.nixlore.dev>
References: <370089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370089/commits/d01038921c03a0237a1a23cb4b7ad94ca94036a5
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 nixos/modules/virtualisation/oci-containers.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/virtualisation/oci-containers.nix b/nixos/modules/virtualisation/oci-containers.nix
index 61593dc234ab..89e2b7e0f863 100644
--- a/nixos/modules/virtualisation/oci-containers.nix
+++ b/nixos/modules/virtualisation/oci-containers.nix
@@ -14,7 +14,7 @@ let
   defaultBackend = options.virtualisation.oci-containers.backend.default;
 
   containerOptions =
-    { ... }:
+    { name, ... }:
     {
 
       options = {
@@ -59,6 +59,13 @@ let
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
@@ -525,9 +532,7 @@ in
   config = lib.mkIf (cfg.containers != { }) (
     lib.mkMerge [
       {
-        systemd.services = mapAttrs' (
-          n: v: nameValuePair "${cfg.backend}-${n}" (mkService n v)
-        ) cfg.containers;
+        systemd.services = mapAttrs' (n: v: nameValuePair v.serviceName (mkService n v)) cfg.containers;
 
         assertions =
           let
