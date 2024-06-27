From: "Robert Medeiros" <robert@crimeminister.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] wip
Date: Thu, 27 Jun 2024 23:06:59 +0000
Message-ID: <323033.patch.cf1559daae7f@nixpkgs.nixlore.dev>
In-Reply-To: <323033@nixpkgs.nixlore.dev>
References: <323033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323033/commits/cf1559daae7fddda88d30ccca830b5128a27e49b
X-GitHub-Login: crimeminister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                    |  7 +++++++
 .../modules/services/network-filesystems/iroh.nix  | 14 ++++----------
 2 files changed, 11 insertions(+), 10 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 3cee0e540f84..9f30684474f5 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4095,6 +4095,13 @@
     githubId = 34543609;
     name = "creator54";
   };
+  crimeminister = {
+    email = "robert@crimeminister.org";
+    name = "Robert Medeiros";
+    github = "crimeminister";
+    githubId = 29072;
+    keys = [ { fingerprint = "E3BD A35E 590A 8D29 701A  9723 F448 7FA0 4BC6 44F2"; } ];
+  };
   crinklywrappr = {
     email = "crinklywrappr@pm.me";
     name = "Daniel Fitzpatrick";
diff --git a/nixos/modules/services/network-filesystems/iroh.nix b/nixos/modules/services/network-filesystems/iroh.nix
index 80fb3c9dd970..3e47e21819f9 100644
--- a/nixos/modules/services/network-filesystems/iroh.nix
+++ b/nixos/modules/services/network-filesystems/iroh.nix
@@ -234,6 +234,7 @@ in
 
     # Define the systemd service.
     systemd.services.iroh = {
+      depends = [ "network-online.target" ];
       after = [ "network-online.target" ];
 
       path = [ "/run/wrappers" pkgs.iroh ];
@@ -258,20 +259,13 @@ in
 
         #CacheDirectory = "";
         #ReadWritePaths = cfg.dataDir;
-
-        # # Make sure the socket units are started before ipfs.service
-        # Sockets = [ "ipfs-gateway.socket" "ipfs-api.socket" ];
-        #Restart = "on-failure";
-        #RestartSec = "5s";
       };
 
     };
 
-    #other.opts.go.here = true;
-
-    # meta = {
-    #   maintainers = with lib.maintainers; [ Luflosi ];
-    # };
+    meta = {
+      maintainers = with lib.maintainers; [ crimeminister ];
+    };
 
   };
 }
