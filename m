From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/modemmanager: add a `package` option
Date: Mon, 03 Jun 2024 07:04:06 +0000
Message-ID: <316824.patch.9d4d21b587dd@nixpkgs.nixlore.dev>
In-Reply-To: <316824@nixpkgs.nixlore.dev>
References: <316824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316824/commits/9d4d21b587dd283344fd225a90bd00314ae39659
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is helpful for testing module changes or making downstream patches
in a way which doesn't force large rebuilds as an overlay would.
---
 .../services/networking/modemmanager.nix        | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/networking/modemmanager.nix b/nixos/modules/services/networking/modemmanager.nix
index 7cb399bf76a8..fefee7a448eb 100644
--- a/nixos/modules/services/networking/modemmanager.nix
+++ b/nixos/modules/services/networking/modemmanager.nix
@@ -1,4 +1,9 @@
-{ config, lib, ... }:
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
 let
   cfg = config.networking.modemmanager;
 in
@@ -20,6 +25,8 @@ in
         '';
       };
 
+      package = mkPackageOption pkgs "modemmanager" { };
+
       fccUnlockScripts = mkOption {
         type = types.listOf (
           types.submodule {
@@ -82,9 +89,9 @@ in
       });
     '';
 
-    environment.systemPackages = [ pkgs.modemmanager ];
-    systemd.packages = [ pkgs.modemmanager ];
-    services.dbus.packages = [ pkgs.modemmanager ];
-    services.udev.packages = [ pkgs.modemmanager ];
+    environment.systemPackages = [ cfg.package ];
+    systemd.packages = [ cfg.package ];
+    services.dbus.packages = [ cfg.package ];
+    services.udev.packages = [ cfg.package ];
   };
 }
