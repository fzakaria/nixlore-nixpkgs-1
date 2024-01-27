From: "elfahor" <elfahor@gmx.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/ombi: remove lib.mdDoc
Date: Sat, 27 Jan 2024 18:14:12 +0000
Message-ID: <284311.patch.106710b5e1d0@nixpkgs.nixlore.dev>
In-Reply-To: <284311@nixpkgs.nixlore.dev>
References: <284311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284311/commits/106710b5e1d01d871a527ef17bdd17cdc485df96
X-GitHub-Login: Elfahor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/ombi.nix | 24 +++++++++++++-----------
 1 file changed, 13 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/services/misc/ombi.nix b/nixos/modules/services/misc/ombi.nix
index b5062dd8416b..b13d83438233 100644
--- a/nixos/modules/services/misc/ombi.nix
+++ b/nixos/modules/services/misc/ombi.nix
@@ -7,46 +7,48 @@ let cfg = config.services.ombi;
 in {
   options = {
     services.ombi = {
-      enable = mkEnableOption (lib.mdDoc ''
-        Ombi.
-        Optionally see <https://docs.ombi.app/info/reverse-proxy>
-        on how to set up a reverse proxy
-      '');
+      enable = mkEnableOption (
+        ''
+          Ombi.
+          Optionally see <https://docs.ombi.app/info/reverse-proxy>
+          on how to set up a reverse proxy
+        ''
+      );
 
       dataDir = mkOption {
         type = types.str;
         default = "/var/lib/ombi";
-        description = lib.mdDoc "The directory where Ombi stores its data files.";
+        description = "The directory where Ombi stores its data files.";
       };
 
       port = mkOption {
         type = types.port;
         default = 5000;
-        description = lib.mdDoc "The port for the Ombi web interface.";
+        description = "The port for the Ombi web interface.";
       };
 
       openFirewall = mkOption {
         type = types.bool;
         default = false;
-        description = lib.mdDoc "Open ports in the firewall for the Ombi web interface.";
+        description = "Open ports in the firewall for the Ombi web interface.";
       };
 
       baseUrl = mkOption {
         type = types.str;
         default = "/";
-        description = lib.mdDoc "The base URL for the Ombi web interface.";
+        description = "The base URL for the Ombi web interface.";
       };
 
       user = mkOption {
         type = types.str;
         default = "ombi";
-        description = lib.mdDoc "User account under which Ombi runs.";
+        description = "User account under which Ombi runs.";
       };
 
       group = mkOption {
         type = types.str;
         default = "ombi";
-        description = lib.mdDoc "Group under which Ombi runs.";
+        description = "Group under which Ombi runs.";
       };
     };
   };
