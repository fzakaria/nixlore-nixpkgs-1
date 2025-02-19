From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] technitium-dns-server: fix inaccessible state directory
Date: Wed, 19 Feb 2025 01:27:39 +0000
Message-ID: <383225.patch.6994d6098ec5@nixpkgs.nixlore.dev>
In-Reply-To: <383225@nixpkgs.nixlore.dev>
References: <383225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383225/commits/6994d6098ec5519f0d4657f92f4947043713b6cd
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/technitium-dns-server.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/nixos/modules/services/networking/technitium-dns-server.nix b/nixos/modules/services/networking/technitium-dns-server.nix
index 0c8499e072d4..143b0c43cfdc 100644
--- a/nixos/modules/services/networking/technitium-dns-server.nix
+++ b/nixos/modules/services/networking/technitium-dns-server.nix
@@ -7,7 +7,6 @@
 
 let
   cfg = config.services.technitium-dns-server;
-  stateDir = "/var/lib/technitium-dns-server";
   inherit (lib)
     mkEnableOption
     mkPackageOption
@@ -61,13 +60,11 @@ in
       after = [ "network.target" ];
 
       serviceConfig = {
-        ExecStart = "${cfg.package}/bin/technitium-dns-server ${stateDir}";
+        ExecStart = "${cfg.package}/bin/technitium-dns-server $STATE_DIRECTORY";
 
         DynamicUser = true;
 
         StateDirectory = "technitium-dns-server";
-        WorkingDirectory = stateDir;
-        BindPaths = stateDir;
 
         Restart = "always";
         RestartSec = 10;
