From: "Thomas Booker" <tw.booker@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/geoclue2: add "sm.puri.Phosh" and lipstick to default agentWhitelist and appConfig
Date: Tue, 31 Dec 2024 23:24:24 +0000
Message-ID: <369810.patch.b22e405d3a38@nixpkgs.nixlore.dev>
In-Reply-To: <369810@nixpkgs.nixlore.dev>
References: <369810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369810/commits/b22e405d3a3856088eee77fb950e443d7ea7cee3
X-GitHub-Login: CoderThomasB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These applications are already specified in the geoclue upstream config, and without this change phosh can't handel location.

Also added comments refanceing the location of the appConfig in other nix modules.
---
 nixos/modules/services/desktops/geoclue2.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/nixos/modules/services/desktops/geoclue2.nix b/nixos/modules/services/desktops/geoclue2.nix
index dff81598b34d..816bf92ebe61 100644
--- a/nixos/modules/services/desktops/geoclue2.nix
+++ b/nixos/modules/services/desktops/geoclue2.nix
@@ -199,6 +199,8 @@ in
           "geoclue-demo-agent"
           "gnome-shell"
           "io.elementary.desktop.agent-geoclue2"
+          "sm.puri.Phosh"
+          "lipstick"
         ];
         description = ''
           Whitelist of desktop IDs (without .desktop part) of all agents geoclue will recognise
@@ -262,6 +264,15 @@ in
       };
     };
 
+    # Gnome appConfig in gnome.nix:368
+
+    # Elementary appConfig in pantheon.nix:163
+
+    services.geoclue2.appConfig."sm.puri.Phosh" = {
+      isAllowed = true;
+      isSystem = true;
+    };
+
     services.geoclue2.appConfig.epiphany = {
       isAllowed = true;
       isSystem = false;
@@ -272,6 +283,11 @@ in
       isSystem = false;
     };
 
+    services.geoclue2.appConfig.lipstick = {
+      isAllowed = true;
+      isSystem = true;
+    };
+
     environment.etc."geoclue/geoclue.conf".text = lib.generators.toINI { } (
       {
         agent = {
