From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/64] nixos/moonraker: tmpfiles.rules -> tmpfiles.settings
Date: Sun, 22 Sep 2024 20:19:27 +0000
Message-ID: <343796.patch.4d4db68afacd@nixpkgs.nixlore.dev>
In-Reply-To: <343796@nixpkgs.nixlore.dev>
References: <343796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343796/commits/4d4db68afacd0ca3d95ffb615acf2f48c159ad3d
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/moonraker.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/misc/moonraker.nix b/nixos/modules/services/misc/moonraker.nix
index b9ddace19e91..444aebd13c72 100644
--- a/nixos/modules/services/misc/moonraker.nix
+++ b/nixos/modules/services/misc/moonraker.nix
@@ -151,9 +151,14 @@ in {
       fullConfig = lib.recursiveUpdate cfg.settings forcedConfig;
     in format.generate "moonraker.cfg" fullConfig;
 
-    systemd.tmpfiles.rules = [
-      "d '${cfg.stateDir}' - ${cfg.user} ${cfg.group} - -"
-    ] ++ lib.optional (cfg.configDir != null) "d '${cfg.configDir}' - ${cfg.user} ${cfg.group} - -";
+    systemd.tmpfiles.settings."10-moonraker" = {
+      ${cfg.stateDir}.d = {
+        inherit (cfg) user group;
+      };
+      ${cfg.configDir}.d = {
+        inherit (cfg) user group;
+      };
+    };
 
     systemd.services.moonraker = {
       description = "Moonraker, an API web server for Klipper";
