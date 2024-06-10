From: =?utf-8?q?Christina_S=C3=B8rensen?= <ces@fem.gg>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] kminion: format source
Date: Mon, 10 Jun 2024 13:15:50 +0000
Message-ID: <318792.patch.8373b658567f@nixpkgs.nixlore.dev>
In-Reply-To: <318792@nixpkgs.nixlore.dev>
References: <318792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318792/commits/8373b658567fd15bde88bb100fc9bedaeecc51d4
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Christina Sørensen <ces@fem.gg>
---
 .../monitoring/prometheus/exporters/kafka.nix | 51 +++++++++++--------
 pkgs/by-name/km/kminion/package.nix           | 11 ++--
 2 files changed, 37 insertions(+), 25 deletions(-)

diff --git a/nixos/modules/services/monitoring/prometheus/exporters/kafka.nix b/nixos/modules/services/monitoring/prometheus/exporters/kafka.nix
index 6fa206d3dae2..ebe17e08aeac 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/kafka.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/kafka.nix
@@ -1,4 +1,9 @@
-{ config, lib, pkgs, ... }:
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
 
 let
   cfg = config.services.prometheus.exporters.kafka;
@@ -9,7 +14,8 @@ let
     types
     concatStringsSep
     ;
-in {
+in
+{
   port = 8080;
 
   extraOpts = {
@@ -24,22 +30,27 @@ in {
       '';
     };
   };
-  serviceOpts = mkMerge ([{
-    serviceConfig = {
-      ExecStart = ''
-        ${lib.getExe cfg.package}
-      '';
-      EnvironmentFile = mkIf (cfg.environmentFile != null) cfg.environmentFile;
-      RestartSec = "5s";
-      RestrictAddressFamilies = [
-        "AF_INET"
-        "AF_INET6"
-      ];
-    };
-  }] ++ [
-    (mkIf config.services.apache-kafka.enable {
-      after = [ "apache-kafka.service" ];
-      requires = [ "apache-kafka.service" ];
-    })
-  ]);
+  serviceOpts = mkMerge (
+    [
+      {
+        serviceConfig = {
+          ExecStart = ''
+            ${lib.getExe cfg.package}
+          '';
+          EnvironmentFile = mkIf (cfg.environmentFile != null) cfg.environmentFile;
+          RestartSec = "5s";
+          RestrictAddressFamilies = [
+            "AF_INET"
+            "AF_INET6"
+          ];
+        };
+      }
+    ]
+    ++ [
+      (mkIf config.services.apache-kafka.enable {
+        after = [ "apache-kafka.service" ];
+        requires = [ "apache-kafka.service" ];
+      })
+    ]
+  );
 }
diff --git a/pkgs/by-name/km/kminion/package.nix b/pkgs/by-name/km/kminion/package.nix
index 61b51836e4c5..053db4f4bfa3 100644
--- a/pkgs/by-name/km/kminion/package.nix
+++ b/pkgs/by-name/km/kminion/package.nix
@@ -1,8 +1,9 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, buildGoModule
-, nixosTests
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  buildGoModule,
+  nixosTests,
 }:
 
 buildGoModule {
