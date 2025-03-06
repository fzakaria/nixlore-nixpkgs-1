From: "M0ustach3" <37956764+M0ustach3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] nixos/crowdsec: reduced number of derivation by using toJSON
Date: Thu, 06 Mar 2025 15:40:32 +0000
Message-ID: <387625.patch.d5057df8f9f7@nixpkgs.nixlore.dev>
In-Reply-To: <387625@nixpkgs.nixlore.dev>
References: <387625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387625/commits/d5057df8f9f73740c51814c50e69c680edc7c0ac
X-GitHub-Login: M0ustach3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/crowdsec.nix | 22 ++++++++++----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
index e71b5f97f1df..a0857054f52a 100644
--- a/nixos/modules/services/security/crowdsec.nix
+++ b/nixos/modules/services/security/crowdsec.nix
@@ -535,16 +535,16 @@ in
       );
       localContextsMap = (map (format.generate "context.yaml") cfg.localConfig.contexts);
       localNotificationsMap = (map (format.generate "notification.yaml") cfg.localConfig.notifications);
-      localProfilesFile = pkgs.writeText "local_profiles.yaml" (
-        lib.strings.concatMapStringsSep "\n---\n" (filename: builtins.readFile filename) (
-          map (prof: format.generate "profile.yaml" prof) cfg.localConfig.profiles
-        )
-      );
-      localAcquisisionFile = pkgs.writeText "local_acquisisions.yaml" (
-        lib.strings.concatMapStringsSep "\n---\n" (filename: builtins.readFile filename) (
-          map (prof: format.generate "acquisition.yaml" prof) cfg.localConfig.acquisitions
-        )
-      );
+      localProfilesFile = pkgs.writeText "local_profiles.yaml" ''
+        ---
+        ${lib.strings.concatMapStringsSep "\n---\n" builtins.toJSON cfg.localConfig.profiles}
+        ---
+      '';
+      localAcquisisionFile = pkgs.writeText "local_acquisisions.yaml" ''
+        ---
+        ${lib.strings.concatMapStringsSep "\n---\n" builtins.toJSON cfg.localConfig.acquisitions}
+        ---
+      '';
 
     in
     lib.mkIf (cfg.enable) {
@@ -734,7 +734,7 @@ in
               let
                 scriptArray =
                   [
-                    "set -euxo pipefail"
+                    "set -euo pipefail"
                     "${lib.getExe cscli} hub update"
                   ]
                   ++ lib.optionals (cfg.hub.collections != [ ]) [
