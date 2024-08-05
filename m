From: "harrys522" <hsackman@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 096/100] Update admin service commit hash and usage for config parsing
Date: Mon, 05 Aug 2024 04:07:45 +0000
Message-ID: <332392.patch.dd27f53af44a@nixpkgs.nixlore.dev>
In-Reply-To: <332392@nixpkgs.nixlore.dev>
References: <332392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332392/commits/dd27f53af44a19dda7d3c181cfdabc913a52119c
X-GitHub-Login: harrys522
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 flake.lock                                    | 36 +------------------
 flake.nix                                     |  1 -
 .../modules/services/openmesh/xnode/admin.nix |  6 ++--
 repo/pkgs/openmesh/xnode/admin/default.nix    | 16 ++++-----
 systems/custom-formats/netboot.nix            |  2 +-
 5 files changed, 13 insertions(+), 48 deletions(-)

diff --git a/flake.lock b/flake.lock
index 387896fe1228..91db8e913e0c 100644
--- a/flake.lock
+++ b/flake.lock
@@ -66,44 +66,10 @@
         "type": "github"
       }
     },
-    "nixpkgs_3": {
-      "locked": {
-        "lastModified": 1712222121,
-        "narHash": "sha256-8f3glF4uwsPlDvaKDRgXD9xGe4YoCH4jA8ICxy/NbCo=",
-        "owner": "NixOS",
-        "repo": "nixpkgs",
-        "rev": "23ff7d9dc4f3d553939e7bfe0d2667198f993536",
-        "type": "github"
-      },
-      "original": {
-        "id": "nixpkgs",
-        "ref": "nixpkgs-unstable",
-        "type": "indirect"
-      }
-    },
     "root": {
       "inputs": {
         "nixos-generators": "nixos-generators",
-        "nixpkgs": "nixpkgs_2",
-        "xnodepkgs": "xnodepkgs"
-      }
-    },
-    "xnodepkgs": {
-      "inputs": {
-        "nixpkgs": "nixpkgs_3"
-      },
-      "locked": {
-        "lastModified": 1717211961,
-        "narHash": "sha256-yE2VYuEjJd8/bVtiylNtuv3zezCuWULW0YumpQ88Nr8=",
-        "owner": "harrys522",
-        "repo": "my-nix-pkgs",
-        "rev": "9706d282e509e1349ee8a0636c5757fd6832e710",
-        "type": "github"
-      },
-      "original": {
-        "owner": "harrys522",
-        "repo": "my-nix-pkgs",
-        "type": "github"
+        "nixpkgs": "nixpkgs_2"
       }
     }
   },
diff --git a/flake.nix b/flake.nix
index 27af9bbc992a..984a9e4aa4aa 100644
--- a/flake.nix
+++ b/flake.nix
@@ -3,7 +3,6 @@
   inputs = {
     nixpkgs.url = "github:openmesh-network/xnodepkgs/dev";
     nixos-generators.url = "github:nix-community/nixos-generators";
-    xnodepkgs.url = "github:harrys522/my-nix-pkgs";
   };
   outputs = inputs:
     let
diff --git a/repo/modules/services/openmesh/xnode/admin.nix b/repo/modules/services/openmesh/xnode/admin.nix
index 3b97af533d4b..87a993cd6901 100644
--- a/repo/modules/services/openmesh/xnode/admin.nix
+++ b/repo/modules/services/openmesh/xnode/admin.nix
@@ -53,9 +53,9 @@ in
       wants = [ "network-online.target" ];
 
       serviceConfig = {
-        ExecStart = ''${lib.getExe cfg.package} -p ${cfg.stateDir} ${cfg.remoteDir} ${toString cfg.searchInterval}''; 
-        ExecStartPre = ''-${lib.getExe pkgs.git} clone --branch dev https://github.com/openmesh-network/xnodeos ${cfg.stateDir}/xnodeos'';
-        ExecCondition = ''-${lib.getExe pkgs.git} pull --branch dev https://github.com/openmesh-network/xnodeos ${cfg.stateDir}/xnodeos'';
+        ExecStart = ''${lib.getExe cfg.package} --remote ${cfg.remoteDir} ${cfg.stateDir}''; 
+        ExecStartPre = ''-${lib.getExe pkgs.git} clone --branch feature/xnode-admin-service https://github.com/openmesh-network/xnodeos ${cfg.stateDir}/xnodeos'';
+        ExecCondition = ''-${lib.getExe pkgs.git} pull --branch feature/xnode-admin-service https://github.com/openmesh-network/xnodeos ${cfg.stateDir}/xnodeos'';   
         Restart = "always";
         WorkingDirectory = cfg.stateDir;
         StateDirectory = "openmesh-xnode-admin";
diff --git a/repo/pkgs/openmesh/xnode/admin/default.nix b/repo/pkgs/openmesh/xnode/admin/default.nix
index ce3423ac4d1b..41cffa730a71 100644
--- a/repo/pkgs/openmesh/xnode/admin/default.nix
+++ b/repo/pkgs/openmesh/xnode/admin/default.nix
@@ -8,8 +8,8 @@ pkgs.python3Packages.buildPythonPackage rec {
   src = pkgs.fetchFromGitHub {
     owner = "Openmesh-Network";
     repo = pname;
-    rev = "b3ea84ac6d095dfaf260976dd04a84d2cd77c21c";
-    sha256 = "1q14lvppzyimmrpnmznxycv0x0k0d86h9v2mm7wyg9wqw45c1ypw";
+    rev = "fad3f3136e868a131a0f3735cb0fae3224e45047";
+    sha256 = "1fqkir6847x19fprbjpma8n6ma5ldgvj3ljlfc4bw73g3aihr69n";
   };
 
   nativeBuildInputs = [
@@ -23,10 +23,10 @@ pkgs.python3Packages.buildPythonPackage rec {
   ];
 
   meta = with lib; {
-      homepage = "https://openmesh.network/";
-      description = "Agent service for Xnode reconfiguration and management";
-      mainProgram = "openmesh-xnode-admin";
-      #license = with licenses; [ x ];
-      maintainers = with maintainers; [ harrys522 j-openmesh ];
-    };
+    homepage = "https://openmesh.network/";
+    description = "Agent service for Xnode reconfiguration and management";
+    mainProgram = "openmesh-xnode-admin";
+    #license = with licenses; [ x ];
+    maintainers = with maintainers; [ harrys522 j-openmesh ];
+  };
 }
diff --git a/systems/custom-formats/netboot.nix b/systems/custom-formats/netboot.nix
index 28101a0b954a..fe5978255c8c 100644
--- a/systems/custom-formats/netboot.nix
+++ b/systems/custom-formats/netboot.nix
@@ -41,7 +41,7 @@
         #   - xnode_version
         #   - xnode_uuid
         #   - xnode_access_token
-        kernel http://127.0.0.1:8000/kernel initrd=initrd init=${builtins.unsafeDiscardStringContext config.system.build.toplevel}/init ${toString config.boot.kernelParams} -- XNODE_VERSION=''${xnode_version} XNODE_UUID=''${xnode_uuid} XNODE_ACCESS_TOKEN=''${xnode_access_token}
+        kernel http://127.0.0.1:8000/kernel initrd=initrd init=${builtins.unsafeDiscardStringContext config.system.build.toplevel}/init ${toString config.boot.kernelParams} -- XNODE_VERSION=''${xnode_version} XNODE_UUID=''${xnode_uuid} XNODE_ACCESS_TOKEN=''${xnode_access_token} AVOID_NEWLINE=1
         initrd http://127.0.0.1:8000/initrd
         boot
       '';
