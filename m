From: "Stephen Huan" <stephen.huan@cgdct.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/geoclue2: remove unnecessary conf.d file
Date: Wed, 24 Jul 2024 13:38:54 +0000
Message-ID: <329654.patch.99c6ec49a8b7@nixpkgs.nixlore.dev>
In-Reply-To: <329654@nixpkgs.nixlore.dev>
References: <329654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329654/commits/99c6ec49a8b7e0a8cb43d7b6e07a974c5cda6c54
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktops/geoclue2.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/desktops/geoclue2.nix b/nixos/modules/services/desktops/geoclue2.nix
index 21195c36caff..4ce290cfe115 100644
--- a/nixos/modules/services/desktops/geoclue2.nix
+++ b/nixos/modules/services/desktops/geoclue2.nix
@@ -376,6 +376,9 @@ in
           compass = {
             enable = cfg.enableCompass;
           };
+          static-source = {
+            inherit (cfg.staticSource) enable;
+          };
         }
         // lib.mapAttrs' appConfigToINICompatible cfg.appConfig
       );
@@ -390,12 +393,6 @@ in
         enableCompass = lib.mkDefault false;
       };
 
-      environment.etc."geoclue/conf.d/static.conf".text = ''
-        # Position is configured in /etc/geolocation
-        [static-source]
-        enable=true
-      '';
-
       environment.etc.geolocation = {
         user = lib.mkDefault "geoclue";
         group = lib.mkDefault "geoclue";
