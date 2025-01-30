From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] fixup! nixos/systemd: add bool option to enable basically all hardening options
Date: Thu, 30 Jan 2025 11:55:56 +0000
Message-ID: <377958.patch.de9984b3339f@nixpkgs.nixlore.dev>
In-Reply-To: <377958@nixpkgs.nixlore.dev>
References: <377958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377958/commits/de9984b3339fe6520fdf165d889b1b3056af784a
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixos/systemd-hardening: emit eval warning for services using outdated hardening profile revisions
---
 nixos/modules/security/systemd-hardening.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/security/systemd-hardening.nix b/nixos/modules/security/systemd-hardening.nix
index 6e3123923702..eb9be79fe8bc 100644
--- a/nixos/modules/security/systemd-hardening.nix
+++ b/nixos/modules/security/systemd-hardening.nix
@@ -124,12 +124,14 @@ let
     # WARNING: breaks dbus
     DynamicUser = true;
   };
+
+  latest = "rev1";
 in
 {
   options.systemd.services = lib.mkOption {
     type = types.attrsOf (
       types.submodule (
-        { config, ... }:
+        { config, name, ... }:
         {
           options.lockdownByDefault = lib.mkOption {
             type = types.nullOr (types.enum (builtins.attrNames hardeningConfigs));
@@ -140,7 +142,13 @@ in
             '';
           };
           config = lib.mkIf (config.lockdownByDefault != null) {
-            serviceConfig = builtins.mapAttrs (n: v: mkDefault v) hardeningConfigs."${config.lockdownByDefault}";
+            serviceConfig =
+              let
+                rev = lib.warnIf (
+                  config.lockdownByDefault != latest
+                ) "systemd.services.${name} uses an outdated hardening profile revision" config.lockdownByDefault;
+              in
+              builtins.mapAttrs (n: v: mkDefault v) hardeningConfigs."${rev}";
           };
         }
       )
