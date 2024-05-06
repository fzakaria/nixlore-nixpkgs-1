From: "V3ntus" <29584664+V3ntus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] ref: remove static uid/gid definition for wazuh user/group
Date: Mon, 06 May 2024 14:37:31 +0000
Message-ID: <309573.patch.2ba509e23d44@nixpkgs.nixlore.dev>
In-Reply-To: <309573@nixpkgs.nixlore.dev>
References: <309573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309573/commits/2ba509e23d440199ddca936a99ca81f1c7b20a8b
X-GitHub-Login: V3ntus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/ids.nix                      | 2 --
 nixos/modules/services/security/wazuh/wazuh.nix | 6 ++----
 2 files changed, 2 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index 6e8eb2e16dab..f26917c0bad5 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -356,7 +356,6 @@ in
       rstudio-server = 324;
       localtimed = 325;
       automatic-timezoned = 326;
-      wazuh = 327;
 
       # When adding a uid, make sure it doesn't match an existing gid. And don't use uids above 399!
 
@@ -667,7 +666,6 @@ in
       rstudio-server = 324;
       localtimed = 325;
       automatic-timezoned = 326;
-      wazuh = 327;
 
       # When adding a gid, make sure it doesn't match an existing
       # uid. Users and groups with the same name should have equal
diff --git a/nixos/modules/services/security/wazuh/wazuh.nix b/nixos/modules/services/security/wazuh/wazuh.nix
index cc787056af7c..7e4f3cf61175 100644
--- a/nixos/modules/services/security/wazuh/wazuh.nix
+++ b/nixos/modules/services/security/wazuh/wazuh.nix
@@ -73,15 +73,13 @@ in {
     ];
 
     users.users.${ wazuhUser } = {
-      uid = config.ids.uids.wazuh;
+      isSystemUser = true;
       group = wazuhGroup;
       description = "Wazuh daemon user";
       home = stateDir;
     };
 
-    users.groups.${ wazuhGroup } = {
-      gid = config.ids.gids.wazuh;
-    };
+    users.groups.${ wazuhGroup } = {};
 
     systemd.tmpfiles.rules = [
       "d ${stateDir} 0750 ${wazuhUser} ${wazuhGroup}"
