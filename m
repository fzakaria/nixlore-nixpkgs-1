From: "Stephen Huan" <stephen.huan@cgdct.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/geoclue2: add compass source
Date: Wed, 24 Jul 2024 13:38:53 +0000
Message-ID: <329654.patch.64fa805552f5@nixpkgs.nixlore.dev>
In-Reply-To: <329654@nixpkgs.nixlore.dev>
References: <329654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329654/commits/64fa805552f52a0eca64ef65308446434fc96e4e
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktops/geoclue2.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/nixos/modules/services/desktops/geoclue2.nix b/nixos/modules/services/desktops/geoclue2.nix
index 1e408890082d..21195c36caff 100644
--- a/nixos/modules/services/desktops/geoclue2.nix
+++ b/nixos/modules/services/desktops/geoclue2.nix
@@ -233,6 +233,14 @@ in
         '';
       };
 
+      enableCompass = lib.mkOption {
+        type = lib.types.bool;
+        default = true;
+        description = ''
+          Whether to enable Compass source.
+        '';
+      };
+
       staticSource = {
         enable = lib.mkEnableOption "Geoclue fixed location source";
         location = lib.mkOption {
@@ -365,6 +373,9 @@ in
             submission-url = cfg.submissionUrl;
             submission-nick = cfg.submissionNick;
           };
+          compass = {
+            enable = cfg.enableCompass;
+          };
         }
         // lib.mapAttrs' appConfigToINICompatible cfg.appConfig
       );
@@ -376,6 +387,7 @@ in
         enableCDMA = lib.mkDefault false;
         enableModemGPS = lib.mkDefault false;
         enableWifi = lib.mkDefault false;
+        enableCompass = lib.mkDefault false;
       };
 
       environment.etc."geoclue/conf.d/static.conf".text = ''
