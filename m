From: "harrys522" <hsackman@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] testing
Date: Mon, 05 Aug 2024 04:07:28 +0000
Message-ID: <332392.patch.b28ea00e6d29@nixpkgs.nixlore.dev>
In-Reply-To: <332392@nixpkgs.nixlore.dev>
References: <332392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332392/commits/b28ea00e6d29d356c453d386a9926ba88eaec6df
X-GitHub-Login: harrys522
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 repo/modules/services/openmesh/xnode/admin.nix | 6 +++---
 repo/pkgs/openmesh/xnode/admin/default.nix     | 4 ++--
 systems/custom-formats/netboot.nix             | 5 ++---
 systems/netboot.nix                            | 4 ++--
 4 files changed, 9 insertions(+), 10 deletions(-)

diff --git a/repo/modules/services/openmesh/xnode/admin.nix b/repo/modules/services/openmesh/xnode/admin.nix
index 8938211207d0..698f48237d76 100644
--- a/repo/modules/services/openmesh/xnode/admin.nix
+++ b/repo/modules/services/openmesh/xnode/admin.nix
@@ -32,7 +32,7 @@ in
 
     remoteDir = mkOption {
       type = types.str;
-      default = "https://dpl-backend-staging.up.railway.app/xnodes/functions";
+      default = "https://dpl-staging.openmesh.network/xnodes/functions";
       description = "The remote repository to pull down a configuration from.";
     };
 
@@ -54,8 +54,8 @@ in
 
       serviceConfig = {
         ExecStart = ''${lib.getExe cfg.package} -p ${cfg.stateDir} ${cfg.remoteDir} ${toString cfg.searchInterval}''; 
-        ExecStartPre = ''-${lib.getExe pkgs.git} clone --branch feature/import-agent-config-dynamically https://github.com/openmesh-network/xnodeos ${cfg.stateDir}/xnodeos'';
-        ExecCondition = ''-${lib.getExe pkgs.git} pull --branch feature/import-agent-config-dynamically https://github.com/openmesh-network/xnodeos ${cfg.stateDir}/xnodeos'';
+        ExecStartPre = ''-${lib.getExe pkgs.git} clone --branch feature/import-agent-config-dynamically-testing https://github.com/openmesh-network/xnodeos ${cfg.stateDir}/xnodeos'';
+        ExecCondition = ''-${lib.getExe pkgs.git} pull --branch feature/import-agent-config-dynamically-testing https://github.com/openmesh-network/xnodeos ${cfg.stateDir}/xnodeos'';
         Restart = "always";
         WorkingDirectory = cfg.stateDir;
         StateDirectory = "openmesh-xnode-admin";
diff --git a/repo/pkgs/openmesh/xnode/admin/default.nix b/repo/pkgs/openmesh/xnode/admin/default.nix
index 2908115dfd23..ce3423ac4d1b 100644
--- a/repo/pkgs/openmesh/xnode/admin/default.nix
+++ b/repo/pkgs/openmesh/xnode/admin/default.nix
@@ -8,8 +8,8 @@ pkgs.python3Packages.buildPythonPackage rec {
   src = pkgs.fetchFromGitHub {
     owner = "Openmesh-Network";
     repo = pname;
-    rev = "48f7724fe62308465572dc1d53842776b4a2dcdd";
-    sha256 = "19vmk9fxm3q0x6as2rrcr1dcrf68v1xwf1dbrphh98ivnqb4yfym";
+    rev = "b3ea84ac6d095dfaf260976dd04a84d2cd77c21c";
+    sha256 = "1q14lvppzyimmrpnmznxycv0x0k0d86h9v2mm7wyg9wqw45c1ypw";
   };
 
   nativeBuildInputs = [
diff --git a/systems/custom-formats/netboot.nix b/systems/custom-formats/netboot.nix
index 7f62e2c78e85..5fcaefedf040 100644
--- a/systems/custom-formats/netboot.nix
+++ b/systems/custom-formats/netboot.nix
@@ -15,12 +15,11 @@
       nuke-refs $out/kernel
     '';
     xnode_version = "0";
-    xnode_uuid = "d9be30bf-1501-446d-8815-23fcb37a375c"; # XU Controller inserts these already
-    xnode_access_token = "RQ7YYfRP2J8BNkNDDQu5Kp8oLC1ajZMNLDtRYxLX8ylhFeImgq1RLvzp6FYOqa1B";
+    xnode_uuid = "BFA511IU2MV-RAZSDP7BBME";
+    xnode_access_token = "BmK6+mx7lHDS6whoQIAnh5QvvqRvXtYaSqHSV/Tqlyzilsw8q7frSAJ2kj8ja47r0we4UtrpzonCVxmPV3AUKA==";
     ipxe_script = pkgs.writeTextFile {
       executable = false;
       name = "ipxe";
-
       text = ''
         #!ipxe
         # TODO: MAKE CONFIGURABLE WITH iPXE VARS for CHAINLOAD
diff --git a/systems/netboot.nix b/systems/netboot.nix
index c1129bef6d2f..44a5a6405f94 100644
--- a/systems/netboot.nix
+++ b/systems/netboot.nix
@@ -21,7 +21,7 @@ let
           xnode = {
             admin = {
               enable = true;
-              remoteDir = "http://dpl-staging.openmesh.network/xnodes/functions";
+              remoteDir = "http://10.0.13.206:3003/xnodes/functions";
             };
           };
         };
@@ -50,7 +50,7 @@ let
                                 nixpkgs.config.allowUnfree = true;
                                 services.openmesh.xnode.admin = {
                                   enable = true;
-                                  remoteDir = "https://dpl-staging.openmesh.network/xnodes/functions";
+                                  remoteDir = "http://10.0.13.206:3003/xnodes/functions";
                                 };
                                 users.users = {
                                   "xnode" = {
