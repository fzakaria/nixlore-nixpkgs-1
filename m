From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gphoto2: Add option for group name
Date: Mon, 18 Mar 2024 07:06:42 +0000
Message-ID: <296832.patch.de1d53c404f6@nixpkgs.nixlore.dev>
In-Reply-To: <296832@nixpkgs.nixlore.dev>
References: <296832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296832/commits/de1d53c404f62a990f0c7152fdd3f35a0643475c
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enables referencing it in configuration dynamically, rather than with a
magic string.

Closes #294871.
---
 nixos/modules/programs/gphoto2.nix     | 28 ++++++++++++++++++--------
 nixos/tests/all-tests.nix              |  1 +
 pkgs/by-name/li/libgphoto2/package.nix |  6 ++++--
 3 files changed, 25 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/programs/gphoto2.nix b/nixos/modules/programs/gphoto2.nix
index 1099241a5486..0e6d7c0f7e7d 100644
--- a/nixos/modules/programs/gphoto2.nix
+++ b/nixos/modules/programs/gphoto2.nix
@@ -1,10 +1,14 @@
 {
   config,
   lib,
+  options,
   pkgs,
   ...
 }:
-
+let
+  cfg = config.programs.gphoto2;
+  opt = options.programs.gphoto2;
+in
 {
   meta.maintainers = [ lib.maintainers.league ];
 
@@ -14,20 +18,28 @@
       enable = lib.mkOption {
         default = false;
         type = lib.types.bool;
+        description = "Whether to configure system to use gphoto2.";
+      };
+      group = lib.mkOption {
         description = ''
-          Whether to configure system to use gphoto2.
-          To grant digital camera access to a user, the user must
-          be part of the camera group:
-          `users.users.alice.extraGroups = ["camera"];`
+          Group created when gphoto2 is enabled.
+
+          To grant digital camera access to a user, the user must be part of this group:
+          `users.users.alice.extraGroups = [ config.programs.gphoto2.group ];`.
         '';
+        type = lib.types.str;
+        default = cfg.libgphoto2Package.group;
+        defaultText = lib.literalExpression "config.programs.gphoto2.libgphoto2Package.group";
+        readOnly = true;
       };
+      libgphoto2Package = lib.mkPackageOption pkgs "libgphoto2" { };
     };
   };
 
   ###### implementation
-  config = lib.mkIf config.programs.gphoto2.enable {
-    services.udev.packages = [ pkgs.libgphoto2 ];
+  config = lib.mkIf cfg.enable {
+    services.udev.packages = [ opt.libgphoto2Package.default ];
     environment.systemPackages = [ pkgs.gphoto2 ];
-    users.groups.camera = { };
+    users.groups."${cfg.group}" = { };
   };
 }
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 98240a9f15e7..e7f9cafa99f1 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -499,6 +499,7 @@ in {
   gotenberg = handleTest ./gotenberg.nix {};
   gotify-server = handleTest ./gotify-server.nix {};
   gotosocial = runTest ./web-apps/gotosocial.nix;
+  gphoto2 = runTest ./gphoto2.nix;
   grafana = handleTest ./grafana {};
   grafana-agent = handleTest ./grafana-agent.nix {};
   graphite = handleTest ./graphite.nix {};
diff --git a/pkgs/by-name/li/libgphoto2/package.nix b/pkgs/by-name/li/libgphoto2/package.nix
index e3101400b22c..cf9b89028caf 100644
--- a/pkgs/by-name/li/libgphoto2/package.nix
+++ b/pkgs/by-name/li/libgphoto2/package.nix
@@ -62,13 +62,15 @@ stdenv.mkDerivation rec {
     ''
       mkdir -p $out/lib/udev/{rules.d,hwdb.d}
       ${executablePrefix}/lib/libgphoto2/print-camera-list \
-          udev-rules version 201 group camera \
+          udev-rules version 201 group ${passthru.group} \
           >$out/lib/udev/rules.d/40-libgphoto2.rules
       ${executablePrefix}/lib/libgphoto2/print-camera-list \
-          hwdb version 201 group camera \
+          hwdb version 201 group ${passthru.group} \
           >$out/lib/udev/hwdb.d/20-gphoto.hwdb
     '';
 
+  passthru.group = "camera";
+
   meta = {
     homepage = "http://www.gphoto.org/proj/libgphoto2/";
     description = "Library for accessing digital cameras";
