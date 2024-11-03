From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/systemd: add autostart in service options
Date: Sun, 03 Nov 2024 13:15:24 +0000
Message-ID: <353371.patch.bff75deedce8@nixpkgs.nixlore.dev>
In-Reply-To: <353371@nixpkgs.nixlore.dev>
References: <353371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353371/commits/bff75deedce85f4a6c37d6301c6ba631e85ce6c8
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 nixos/lib/systemd-types.nix                |  2 ++
 nixos/lib/systemd-unit-options.nix         | 23 +++++++++++++++++++++-
 nixos/modules/system/boot/systemd/user.nix |  2 +-
 3 files changed, 25 insertions(+), 2 deletions(-)

diff --git a/nixos/lib/systemd-types.nix b/nixos/lib/systemd-types.nix
index 65ddb2458627..81f30dce9d71 100644
--- a/nixos/lib/systemd-types.nix
+++ b/nixos/lib/systemd-types.nix
@@ -30,6 +30,7 @@ let
     stage2MountOptions
     stage2PathOptions
     stage2ServiceOptions
+    stage2ServiceOptionsUser
     stage2SliceOptions
     stage2SocketOptions
     stage2TimerOptions
@@ -111,6 +112,7 @@ in
     };
   }));
 
+  userServices = attrsOf (submodule [ stage2ServiceOptions stage2ServiceOptionsUser unitConfig stage2ServiceConfig ]);
   services = attrsOf (submodule [ stage2ServiceOptions unitConfig stage2ServiceConfig ]);
   initrdServices = attrsOf (submodule [ stage1ServiceOptions unitConfig stage1ServiceConfig ]);
 
diff --git a/nixos/lib/systemd-unit-options.nix b/nixos/lib/systemd-unit-options.nix
index b02a11ef33a6..99b81f131483 100644
--- a/nixos/lib/systemd-unit-options.nix
+++ b/nixos/lib/systemd-unit-options.nix
@@ -488,13 +488,34 @@ in rec {
 
   };
 
-  stage2ServiceOptions = {
+  stage2ServiceOptionsUser = {
+    config.defaultAutostartTarget = "default.target";
+  };
+
+  stage2ServiceOptions = {config, ...}: {
     imports = [
       stage2CommonUnitOptions
       serviceOptions
     ];
 
+    config.wantedBy = lib.mkIf config.autoStart [ config.defaultAutostartTarget ];
+
     options = {
+      autoStart = lib.mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Whether to start the service on boot
+        '';
+      };
+      defaultAutostartTarget = mkOption {
+        type = types.str;
+        default = "multi-user.target";
+        internal = true;
+        description = ''
+          What is the name of the target that should be passed to wantedBy if autoStart is enabled.
+        '';
+      };
       restartIfChanged = mkOption {
         type = types.bool;
         default = true;
diff --git a/nixos/modules/system/boot/systemd/user.nix b/nixos/modules/system/boot/systemd/user.nix
index 53fca631678c..0aee52477ded 100644
--- a/nixos/modules/system/boot/systemd/user.nix
+++ b/nixos/modules/system/boot/systemd/user.nix
@@ -79,7 +79,7 @@ in {
 
     systemd.user.services = mkOption {
       default = {};
-      type = systemdUtils.types.services;
+      type = systemdUtils.types.userServices;
       description = "Definition of systemd per-user service units.";
     };
 
