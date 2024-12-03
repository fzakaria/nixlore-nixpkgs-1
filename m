From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/fireqos: modernize
Date: Tue, 03 Dec 2024 20:13:07 +0000
Message-ID: <361542.patch.5a1659c0efd5@nixpkgs.nixlore.dev>
In-Reply-To: <361542@nixpkgs.nixlore.dev>
References: <361542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361542/commits/5a1659c0efd506ed3abb1766ba1db37135d908e6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c91e47f589d09b49e40b59917a38d755dc2fdce3)
---
 nixos/modules/services/networking/fireqos.nix | 26 +++++++++----------
 1 file changed, 12 insertions(+), 14 deletions(-)

diff --git a/nixos/modules/services/networking/fireqos.nix b/nixos/modules/services/networking/fireqos.nix
index eef54f2e5536..eb1e46b4b2d1 100644
--- a/nixos/modules/services/networking/fireqos.nix
+++ b/nixos/modules/services/networking/fireqos.nix
@@ -1,21 +1,19 @@
-{ config, lib, pkgs, ... }:
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
 let
   cfg = config.services.fireqos;
-  fireqosConfig = pkgs.writeText "fireqos.conf" "${cfg.config}";
-in {
+  fireqosConfig = pkgs.writeText "fireqos.conf" cfg.config;
+in
+{
   options.services.fireqos = {
-    enable = lib.mkOption {
-      type = lib.types.bool;
-      default = false;
-      description = ''
-        If enabled, FireQOS will be launched with the specified
-        configuration given in `config`.
-      '';
-    };
+    enable = lib.mkEnableOption "FireQOS";
 
     config = lib.mkOption {
-      type = lib.types.str;
-      default = "";
+      type = lib.types.lines;
       example = ''
         interface wlp3s0 world-in input rate 10mbit ethernet
           class web commit 50kbit
@@ -26,7 +24,7 @@ in {
             match tcp ports 80,443
       '';
       description = ''
-        The FireQOS configuration goes here.
+        The FireQOS configuration.
       '';
     };
   };
