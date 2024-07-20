From: "Benedikt Hiemer" <ben.email@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/journald-gateway: remove assertion making system and user args truly optional
Date: Sat, 20 Jul 2024 11:35:43 +0000
Message-ID: <328645.patch.532ba62c26e7@nixpkgs.nixlore.dev>
In-Reply-To: <328645@nixpkgs.nixlore.dev>
References: <328645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328645/commits/532ba62c26e7f1d85bac9fd507574e438be519e4
X-GitHub-Login: benhiemer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/system/boot/systemd/journald-gateway.nix | 12 ------------
 1 file changed, 12 deletions(-)

diff --git a/nixos/modules/system/boot/systemd/journald-gateway.nix b/nixos/modules/system/boot/systemd/journald-gateway.nix
index f0d80077e6d6..952177f85805 100644
--- a/nixos/modules/system/boot/systemd/journald-gateway.nix
+++ b/nixos/modules/system/boot/systemd/journald-gateway.nix
@@ -108,18 +108,6 @@ in
   };
 
   config = lib.mkIf cfg.enable {
-    assertions = [
-      {
-        # This prevents the weird case were disabling "system" and "user"
-        # actually enables both because the cli flags are not present.
-        assertion = cfg.system || cfg.user;
-        message = ''
-          systemd-journal-gatewayd cannot serve neither "system" nor "user"
-          journals.
-        '';
-      }
-    ];
-
     systemd.additionalUpstreamSystemUnits = [
       "systemd-journal-gatewayd.socket"
       "systemd-journal-gatewayd.service"
