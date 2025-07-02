From: "Chris Kruining" <chris@kruining.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/lanraragi: add openFirewall option
Date: Wed, 02 Jul 2025 18:57:01 +0000
Message-ID: <421882.patch.f7e134def959@nixpkgs.nixlore.dev>
In-Reply-To: <421882@nixpkgs.nixlore.dev>
References: <421882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421882/commits/f7e134def959e06f0f2eed5a9d157aab8a5faa2a
X-GitHub-Login: chris-kruining
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes it easier to set up the service, many other services offer this option
---
 nixos/modules/services/web-apps/lanraragi.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/nixos/modules/services/web-apps/lanraragi.nix b/nixos/modules/services/web-apps/lanraragi.nix
index 4c029d301827..1fbffa47238d 100644
--- a/nixos/modules/services/web-apps/lanraragi.nix
+++ b/nixos/modules/services/web-apps/lanraragi.nix
@@ -22,6 +22,10 @@ in
         description = "Port for LANraragi's web interface.";
       };
 
+      openFirewall = lib.mkEnableOption "" // {
+        description = "Open ports in the firewall for the Radarr web interface.";
+      };
+
       passwordFile = lib.mkOption {
         type = lib.types.nullOr lib.types.path;
         default = null;
@@ -103,5 +107,9 @@ in
           EOF
         '';
     };
+
+    networking.firewall = lib.mkIf cfg.openFirewall {
+      allowedTCPPorts = [ cfg.port ];
+    };
   };
 }
