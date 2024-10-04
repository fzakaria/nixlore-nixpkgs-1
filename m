From: "Philipp Schuster" <philipp.schuster@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] teamviewer: format file
Date: Fri, 04 Oct 2024 07:43:25 +0000
Message-ID: <346365.patch.89ecd0313160@nixpkgs.nixlore.dev>
In-Reply-To: <346365@nixpkgs.nixlore.dev>
References: <346365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346365/commits/89ecd03131603978784cd28bb531e5d727f7cda8
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Streamline the formatting to match other files.
---
 .../modules/services/monitoring/teamviewer.nix | 18 +++++-------------
 1 file changed, 5 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/services/monitoring/teamviewer.nix b/nixos/modules/services/monitoring/teamviewer.nix
index 360cdd1c6b6a..d10aa953800a 100644
--- a/nixos/modules/services/monitoring/teamviewer.nix
+++ b/nixos/modules/services/monitoring/teamviewer.nix
@@ -3,25 +3,14 @@
 with lib;
 
 let
-
   cfg = config.services.teamviewer;
-
 in
-
 {
-
-  ###### interface
-
   options = {
-
     services.teamviewer.enable = mkEnableOption "TeamViewer daemon";
-
   };
 
-  ###### implementation
-
   config = mkIf (cfg.enable) {
-
     environment.systemPackages = [ pkgs.teamviewer ];
 
     services.dbus.packages = [ pkgs.teamviewer ];
@@ -31,7 +20,11 @@ in
 
       wantedBy = [ "multi-user.target" ];
       wants = [ "network-online.target" ];
-      after = [ "network-online.target" "network.target" "dbus.service" ];
+      after = [
+        "network-online.target"
+        "network.target"
+        "dbus.service"
+      ];
       requires = [ "dbus.service" ];
       preStart = "mkdir -pv /var/lib/teamviewer /var/log/teamviewer";
 
@@ -46,5 +39,4 @@ in
       };
     };
   };
-
 }
