From: "Milo Oien-Rochat" <13294739+nikolarobottesla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] create_ap.nix: added configPath option
Date: Thu, 14 Mar 2024 02:14:22 +0000
Message-ID: <295777.patch.2645b7d2f3e3@nixpkgs.nixlore.dev>
In-Reply-To: <295777@nixpkgs.nixlore.dev>
References: <295777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295777/commits/2645b7d2f3e382004e1509dd17d5df2d6b2859cf
X-GitHub-Login: nikolarobottesla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

make it easier to use a secret file
---
 nixos/modules/services/networking/create_ap.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/create_ap.nix b/nixos/modules/services/networking/create_ap.nix
index 994aa6d36d2a..128f2a5a4b9c 100644
--- a/nixos/modules/services/networking/create_ap.nix
+++ b/nixos/modules/services/networking/create_ap.nix
@@ -4,7 +4,7 @@ with lib;
 
 let
   cfg = config.services.create_ap;
-  configFile = pkgs.writeText "create_ap.conf" (generators.toKeyValue { } cfg.settings);
+  configFile = cfg.configPath;
 in {
   options = {
     services.create_ap = {
@@ -24,6 +24,15 @@ in {
           PASSPHRASE = "12345678";
         };
       };
+      configPath = mkOption {
+        type = types.str;
+        default = pkgs.writeText "create_ap.conf" (generators.toKeyValue { } cfg.settings);
+        description = lib.mdDoc ''
+          Configuration file path for `create_ap`, overrides settings.
+          See [upstream example configuration](https://raw.githubusercontent.com/lakinduakash/linux-wifi-hotspot/master/src/scripts/create_ap.conf)
+          for supported values.
+        '';
+      };
     };
   };
 
