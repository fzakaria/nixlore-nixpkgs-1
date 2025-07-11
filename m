From: "PopeRigby" <poperigby@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] Update nixos/modules/services/networking/rustical.nix
Date: Fri, 11 Jul 2025 00:00:48 +0000
Message-ID: <424188.patch.83a7bf875451@nixpkgs.nixlore.dev>
In-Reply-To: <424188@nixpkgs.nixlore.dev>
References: <424188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424188/commits/83a7bf875451a4aaed7bafe21a095edc87c9c1a0
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: h7x4 <h7x4@nani.wtf>
---
 .../modules/services/networking/rustical.nix  | 24 ++++---------------
 1 file changed, 4 insertions(+), 20 deletions(-)

diff --git a/nixos/modules/services/networking/rustical.nix b/nixos/modules/services/networking/rustical.nix
index e2edd7bf54ee..3ee52524d95f 100644
--- a/nixos/modules/services/networking/rustical.nix
+++ b/nixos/modules/services/networking/rustical.nix
@@ -85,16 +85,6 @@ in
       default = false;
       description = "Open ports in the firewall for the Rustical.";
     };
-    user = mkOption {
-      type = str;
-      default = "rustical";
-      description = "User under which the rustical service runs.";
-    };
-    group = mkOption {
-      type = str;
-      default = "rustical";
-      description = "Group under which the rustical service runs.";
-    };
   };
 
   config = mkIf cfg.enable {
@@ -116,14 +106,6 @@ in
       allowedTCPPorts = [ cfg.settings.http.port ];
     };
 
-    users = {
-      users.${cfg.user} = {
-        isSystemUser = true;
-        group = cfg.group;
-      };
-      groups.${cfg.group} = { };
-    };
-
     systemd = {
       services.rustical = {
         description = "A CalDAV/CardDAV server";
@@ -135,8 +117,10 @@ in
           ExecStart = "${getExe cfg.package} --config-file ${settingsFormat.generate "config.toml" cfg.settings}";
           EnvironmentFile = mkIf (cfg.environmentFile != null) cfg.environmentFile;
           StateDirectory = mkIf (cfg.dataDir == "/var/lib/rustical") "rustical";
-          User = cfg.user;
-          Group = cfg.group;
+          DynamicUser = true;
+          PrivateMounts = false;
+          User = "rustical";
+          Group = "rustical";
           Restart = "on-failure";
           # Hardening
           SystemCallFilter = [
