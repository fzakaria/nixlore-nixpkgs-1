From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] fixup! nixos/adguard-exporter: init module
Date: Fri, 24 May 2024 13:44:34 +0000
Message-ID: <314291.patch.fc1f3fdd4513@nixpkgs.nixlore.dev>
In-Reply-To: <314291@nixpkgs.nixlore.dev>
References: <314291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314291/commits/fc1f3fdd4513c44d9903b2454e6969cf3f340b6f
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/adguard-exporter.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/nixos/modules/services/monitoring/adguard-exporter.nix b/nixos/modules/services/monitoring/adguard-exporter.nix
index 8bf10c155d91..100e9e33a3cc 100644
--- a/nixos/modules/services/monitoring/adguard-exporter.nix
+++ b/nixos/modules/services/monitoring/adguard-exporter.nix
@@ -79,13 +79,6 @@ in {
   };
 
   config = mkIf cfg.enable {
-    users.groups.adguard-exporter = { };
-    users.users.adguard-exporter = {
-      description = "adguard-exporter Service User";
-      group = "adguard-exporter";
-      isSystemUser = true;
-    };
-
     systemd.services.adguard-exporter = {
       wantedBy = [ "multi-user.target" ];
       after = [ "network.target" "network-online.target" ];
