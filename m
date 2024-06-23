From: "Faye Duxovni" <duxovni@duxovni.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] syncthing: prevent enabling overrideFolders and autoAcceptFolders simultaneously
Date: Sun, 23 Jun 2024 01:20:21 +0000
Message-ID: <321872.patch.062cdef3dc4d@nixpkgs.nixlore.dev>
In-Reply-To: <321872@nixpkgs.nixlore.dev>
References: <321872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321872/commits/062cdef3dc4d33ef9e1609738dd79e4063c17dd4
X-GitHub-Login: duxovni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/syncthing.nix  | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
index 45503ef89aaa..81fad3cf2e99 100644
--- a/nixos/modules/services/networking/syncthing.nix
+++ b/nixos/modules/services/networking/syncthing.nix
@@ -29,6 +29,8 @@ let
     deviceID = device.id;
   }) cfg.settings.devices;
 
+  anyAutoAccept = builtins.any (dev: dev.autoAcceptFolders) devices;
+
   folders = mapAttrsToList (_: folder: folder //
     throwIf (folder?rescanInterval || folder?watch || folder?watchDelay) ''
       The options services.syncthing.settings.folders.<name>.{rescanInterval,watch,watchDelay}
@@ -180,7 +182,12 @@ in {
 
       overrideFolders = mkOption {
         type = types.bool;
-        default = true;
+        default = !anyAutoAccept;
+        defaultText = literalMD ''
+          `true` unless any device has the
+          [autoAcceptFolders](#opt-services.syncthing.settings.devices.<name>.autoAcceptFolders)
+          option set to `true`.
+        '';
         description = ''
           Whether to delete the folders which are not configured via the
           [folders](#opt-services.syncthing.settings.folders) option.
@@ -611,6 +618,15 @@ in {
   ###### implementation
 
   config = mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = !(cfg.overrideFolders && anyAutoAccept);
+        message = ''
+          services.syncthing.overrideFolders will delete auto-accepted folders
+          from the configuration, creating path conflicts.
+        '';
+      }
+    ];
 
     networking.firewall = mkIf cfg.openDefaultPorts {
       allowedTCPPorts = [ 22000 ];
