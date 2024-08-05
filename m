From: "harrys522" <hsackman@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] Update admin service and package
Date: Mon, 05 Aug 2024 04:07:21 +0000
Message-ID: <332392.patch.ec38e3bd4698@nixpkgs.nixlore.dev>
In-Reply-To: <332392@nixpkgs.nixlore.dev>
References: <332392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332392/commits/ec38e3bd46986da9ecf4817c1b07182a38833669
X-GitHub-Login: harrys522
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 README.md                                      | 2 +-
 repo/modules/services/openmesh/xnode/admin.nix | 2 +-
 repo/pkgs/openmesh/xnode/admin/default.nix     | 4 ++--
 systems/custom-formats/netboot.nix             | 4 ++--
 4 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/README.md b/README.md
index a8892d382e8d..03e272bc968a 100644
--- a/README.md
+++ b/README.md
@@ -13,7 +13,7 @@ You must have the nix package installed for this build to work.
 make clean netboot
 cd result
 python3 -m http.server&
-qemu-system-x86_64 -enable-kvm -m 2G -cpu core2duo -serial mon:stdio -net user,bootfile="http://127.0.0.1:8000/ipxe" -net nic -msg timestamp=on
+qemu-system-x86_64 -enable-kvm -m 4G -cpu core2duo -serial mon:stdio -net user,bootfile="http://127.0.0.1:8000/ipxe" -net nic -msg timestamp=on
 ```
 
 ### FEATURE: SSH-Keys
diff --git a/repo/modules/services/openmesh/xnode/admin.nix b/repo/modules/services/openmesh/xnode/admin.nix
index 2c3a34bb3a6d..343eb41f153a 100644
--- a/repo/modules/services/openmesh/xnode/admin.nix
+++ b/repo/modules/services/openmesh/xnode/admin.nix
@@ -53,7 +53,7 @@ in
       wants = [ "network-online.target" ];
 
       serviceConfig = {
-        ExecStart = ''${lib.getExe cfg.package} -p ${cfg.stateDir}/${cfg.localStateFilename} ${cfg.remoteDir} ${toString cfg.searchInterval}''; 
+        ExecStart = ''${lib.getExe cfg.package} -p ${cfg.stateDir} ${cfg.remoteDir} ${toString cfg.searchInterval}''; 
         ExecStartPre = ''-${lib.getExe pkgs.git} clone --branch feature/import-agent-config-dynamically https://github.com/openmesh-network/xnodeos ${cfg.stateDir}/xnodeos'';
         Restart = "always";
         WorkingDirectory = cfg.stateDir;
diff --git a/repo/pkgs/openmesh/xnode/admin/default.nix b/repo/pkgs/openmesh/xnode/admin/default.nix
index b5da14c62f41..145e1c2b199f 100644
--- a/repo/pkgs/openmesh/xnode/admin/default.nix
+++ b/repo/pkgs/openmesh/xnode/admin/default.nix
@@ -8,8 +8,8 @@ pkgs.python3Packages.buildPythonPackage rec {
   src = pkgs.fetchFromGitHub {
     owner = "Openmesh-Network";
     repo = pname;
-    rev = "43ff75e2cb8aba6203d6bdae8ec5ec4d875b4405";
-    sha256 = "0c7fvv7dw2fha93yqy6z4dnj8b78nq9j56ga0m0iqb7pra1rsni1";
+    rev = "3e0a41b1a10fe3b9f68ab01d709726933a8675dd";
+    sha256 = "19vmk9fxm3q0x6as2rrcr1dcrf68v1xwf1dbrphh98ivnqb4yfym";
   };
 
   nativeBuildInputs = [
diff --git a/systems/custom-formats/netboot.nix b/systems/custom-formats/netboot.nix
index a349e8a57757..7f62e2c78e85 100644
--- a/systems/custom-formats/netboot.nix
+++ b/systems/custom-formats/netboot.nix
@@ -15,8 +15,8 @@
       nuke-refs $out/kernel
     '';
     xnode_version = "0";
-    xnode_uuid = "303a03f7-0619-4bd2-85b7-a56c7e12c4b6"; # XU Controller inserts these already
-    xnode_access_token = "TEEH0Km2gOEppGnArOeqir776lr3F7GisdjRMeQ0YoX4rcmuilV3e5vaPFCM8JFn";
+    xnode_uuid = "d9be30bf-1501-446d-8815-23fcb37a375c"; # XU Controller inserts these already
+    xnode_access_token = "RQ7YYfRP2J8BNkNDDQu5Kp8oLC1ajZMNLDtRYxLX8ylhFeImgq1RLvzp6FYOqa1B";
     ipxe_script = pkgs.writeTextFile {
       executable = false;
       name = "ipxe";
