From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] nixos/hound: restart service on config changes
Date: Fri, 07 Feb 2025 18:16:06 +0000
Message-ID: <380161.patch.f54ca85ca8cc@nixpkgs.nixlore.dev>
In-Reply-To: <380161@nixpkgs.nixlore.dev>
References: <380161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380161/commits/f54ca85ca8cc16624a2a63d822a544b03d860e13
X-GitHub-Login: nickpnevmati
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I expect config changes to be observable in the running service after
`sudo nixos-rebuild switch`. hound doesn't seem to support *reload*, so
use restart instead.

(cherry picked from commit 56bfc5782d9c61b2c542abbfc08a38533fa18148)
---
 nixos/modules/services/search/hound.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/search/hound.nix b/nixos/modules/services/search/hound.nix
index 33ade1b963b4..0d76db97759a 100644
--- a/nixos/modules/services/search/hound.nix
+++ b/nixos/modules/services/search/hound.nix
@@ -7,6 +7,13 @@
 let
   cfg = config.services.hound;
   settingsFormat = pkgs.formats.json { };
+  houndConfigFile = pkgs.writeTextFile {
+    name = "hound-config";
+    text = builtins.toJSON cfg.settings;
+    checkPhase = ''
+      ${cfg.package}/bin/houndd -check-conf -conf $out
+    '';
+  };
 in
 {
   imports = [
@@ -96,13 +103,7 @@ in
       };
     };
 
-    environment.etc."hound/config.json".source = pkgs.writeTextFile {
-      name = "hound-config";
-      text = builtins.toJSON cfg.settings;
-      checkPhase = ''
-        ${cfg.package}/bin/houndd -check-conf -conf $out
-      '';
-    };
+    environment.etc."hound/config.json".source = houndConfigFile;
 
     services.hound.settings = {
       dbpath = "${config.services.hound.home}/data";
@@ -112,6 +113,7 @@ in
       description = "Hound Code Search";
       wantedBy = [ "multi-user.target" ];
       after = [ "network.target" ];
+      restartTriggers = [ houndConfigFile ];
       serviceConfig = {
         User = cfg.user;
         Group = cfg.group;
