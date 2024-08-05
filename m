From: "harrys522" <hsackman@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 074/100] DEMO-READY: revert sudo in rebuild command and disable security hardening
Date: Mon, 05 Aug 2024 04:07:23 +0000
Message-ID: <332392.patch.5f2eeabf16ad@nixpkgs.nixlore.dev>
In-Reply-To: <332392@nixpkgs.nixlore.dev>
References: <332392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332392/commits/5f2eeabf16ad002adb0941773a67cb8e3ed0c6d3
X-GitHub-Login: harrys522
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/openmesh/xnode/admin.nix | 25 ++++++++++---------
 repo/pkgs/openmesh/xnode/admin/default.nix    |  2 +-
 2 files changed, 14 insertions(+), 13 deletions(-)

diff --git a/repo/modules/services/openmesh/xnode/admin.nix b/repo/modules/services/openmesh/xnode/admin.nix
index 97d550a2b656..8938211207d0 100644
--- a/repo/modules/services/openmesh/xnode/admin.nix
+++ b/repo/modules/services/openmesh/xnode/admin.nix
@@ -55,6 +55,7 @@ in
       serviceConfig = {
         ExecStart = ''${lib.getExe cfg.package} -p ${cfg.stateDir} ${cfg.remoteDir} ${toString cfg.searchInterval}''; 
         ExecStartPre = ''-${lib.getExe pkgs.git} clone --branch feature/import-agent-config-dynamically https://github.com/openmesh-network/xnodeos ${cfg.stateDir}/xnodeos'';
+        ExecCondition = ''-${lib.getExe pkgs.git} pull --branch feature/import-agent-config-dynamically https://github.com/openmesh-network/xnodeos ${cfg.stateDir}/xnodeos'';
         Restart = "always";
         WorkingDirectory = cfg.stateDir;
         StateDirectory = "openmesh-xnode-admin";
@@ -62,18 +63,18 @@ in
         RuntimeDirectory = "openmesh-xnode-admin";
         RuntimeDirectoryMode = "0775";
         PrivateTmp = true;
-        DynamicUser = true;
-        DevicePolicy = "closed";
-        LockPersonality = true;
-        PrivateUsers = true;
-        ProtectHome = true;
-        ProtectHostname = true;
-        ProtectKernelLogs = true;
-        ProtectKernelModules = true;
-        ProtectKernelTunables = true;
-        ProtectControlGroups = true;
-        RestrictNamespaces = true;
-        RestrictRealtime = true;
+        User="root";
+        #DevicePolicy = "closed";
+        #LockPersonality = true;
+        #PrivateUsers = true;
+        #ProtectHome = true;
+        #ProtectHostname = true;
+        #ProtectKernelLogs = true;
+        #ProtectKernelModules = true;
+        #ProtectKernelTunables = true;
+        #ProtectControlGroups = true;
+        #RestrictNamespaces = true;
+        #RestrictRealtime = true;
         SystemCallArchitectures = "native";
         Environment="NIX_PATH=nixpkgs=flake:nixpkgs:/nix/var/nix/profiles/per-user/root/channels";
       };
diff --git a/repo/pkgs/openmesh/xnode/admin/default.nix b/repo/pkgs/openmesh/xnode/admin/default.nix
index 145e1c2b199f..2908115dfd23 100644
--- a/repo/pkgs/openmesh/xnode/admin/default.nix
+++ b/repo/pkgs/openmesh/xnode/admin/default.nix
@@ -8,7 +8,7 @@ pkgs.python3Packages.buildPythonPackage rec {
   src = pkgs.fetchFromGitHub {
     owner = "Openmesh-Network";
     repo = pname;
-    rev = "3e0a41b1a10fe3b9f68ab01d709726933a8675dd";
+    rev = "48f7724fe62308465572dc1d53842776b4a2dcdd";
     sha256 = "19vmk9fxm3q0x6as2rrcr1dcrf68v1xwf1dbrphh98ivnqb4yfym";
   };
 
