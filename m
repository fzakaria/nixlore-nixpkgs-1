From: "M0ustach3" <37956764+M0ustach3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] nixos/crowdsec: added upstream systemd options
Date: Thu, 06 Mar 2025 15:40:30 +0000
Message-ID: <387625.patch.61461cf5559a@nixpkgs.nixlore.dev>
In-Reply-To: <387625@nixpkgs.nixlore.dev>
References: <387625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387625/commits/61461cf5559a2f8a23abf005adf10754b22a70cf
X-GitHub-Login: M0ustach3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/crowdsec.nix | 24 ++++++++++++++++----
 1 file changed, 19 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
index a2a5199d5ce0..aa5f7128308b 100644
--- a/nixos/modules/services/security/crowdsec.nix
+++ b/nixos/modules/services/security/crowdsec.nix
@@ -690,11 +690,14 @@ in
           wantedBy = [ "multi-user.target" ];
           after = [ "network-online.target" ];
           wants = [ "network-online.target" ];
+          environment = {
+            LC_ALL = "C";
+            LANG = "C";
+          };
           serviceConfig = {
             User = cfg.user;
             Group = cfg.group;
-            Restart = "on-failure";
-
+            RestartSec = 60;
             LimitNOFILE = lib.mkDefault 65536;
             CapabilityBoundingSet = lib.mkDefault [ ];
             NoNewPrivileges = lib.mkDefault true;
@@ -719,8 +722,15 @@ in
             RestrictSUIDSGID = lib.mkDefault true;
             ExecPaths = [ "/nix/store" ];
             NoExecPaths = [ "/" ];
-
-            ExecStart = "${lib.getExe' pkg "crowdsec"} -c ${configFile}";
+            ExecReload = lib.mkForce [
+              " " # This is needed to clear the ExecReload definitions from upstream
+              "${lib.getExe' pkg "crowdsec"} -c ${configFile} -t -error"
+              "${lib.getExe' pkgs.util-linux "kill"} -HUP $MAINPID"
+            ];
+            ExecStart = [
+              " " # This is needed to clear the ExecStart definitions from upstream
+              "${lib.getExe' pkg "crowdsec"} -c ${configFile}"
+            ];
             ExecStartPre =
               let
                 scriptArray =
@@ -783,7 +793,11 @@ in
 
                 script = pkgs.writeScriptBin "crowdsec-setup" (lib.strings.concatStringsSep "\n" scriptArray);
               in
-              [ "${lib.getExe script}" ];
+              [
+                " " # This is needed to clear the ExecStartPre definitions from upstream
+                "${lib.getExe script}"
+                "${lib.getExe' pkg "crowdsec"} -c ${configFile} -t -error"
+              ];
           };
         };
       };
