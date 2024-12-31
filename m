From: "Thomas Booker" <tw.booker@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/geoclue2: add agentWhitelist option
Date: Tue, 31 Dec 2024 23:24:23 +0000
Message-ID: <369810.patch.4cbcb83f8fad@nixpkgs.nixlore.dev>
In-Reply-To: <369810@nixpkgs.nixlore.dev>
References: <369810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369810/commits/4cbcb83f8fad406390e48072ff8f0394a55f821c
X-GitHub-Login: CoderThomasB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktops/geoclue2.nix | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/desktops/geoclue2.nix b/nixos/modules/services/desktops/geoclue2.nix
index 16d1cb17ca06..dff81598b34d 100644
--- a/nixos/modules/services/desktops/geoclue2.nix
+++ b/nixos/modules/services/desktops/geoclue2.nix
@@ -8,11 +8,6 @@
 let
   cfg = config.services.geoclue2;
 
-  defaultWhitelist = [
-    "gnome-shell"
-    "io.elementary.desktop.agent-geoclue2"
-  ];
-
   appConfigModule = lib.types.submodule (
     { name, ... }:
     {
@@ -198,6 +193,18 @@ in
         '';
       };
 
+      agentWhitelist = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
+        default = [
+          "geoclue-demo-agent"
+          "gnome-shell"
+          "io.elementary.desktop.agent-geoclue2"
+        ];
+        description = ''
+          Whitelist of desktop IDs (without .desktop part) of all agents geoclue will recognise
+        '';
+      };
+
     };
 
   };
@@ -269,7 +276,7 @@ in
       {
         agent = {
           whitelist = lib.concatStringsSep ";" (
-            lib.optional cfg.enableDemoAgent "geoclue-demo-agent" ++ defaultWhitelist
+            cfg.agentWhitelist
           );
         };
         network-nmea = {
