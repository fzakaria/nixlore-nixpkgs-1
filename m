From: "harrys522" <hsackman@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 083/100] Test working with dpl-backend
Date: Mon, 05 Aug 2024 04:07:32 +0000
Message-ID: <332392.patch.3ba881031994@nixpkgs.nixlore.dev>
In-Reply-To: <332392@nixpkgs.nixlore.dev>
References: <332392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332392/commits/3ba88103199484370cc176fd1a389ccf8f8fe51e
X-GitHub-Login: harrys522
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 systems/custom-formats/netboot.nix | 4 ++--
 systems/netboot.nix                | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/systems/custom-formats/netboot.nix b/systems/custom-formats/netboot.nix
index 5fcaefedf040..928b6b143cad 100644
--- a/systems/custom-formats/netboot.nix
+++ b/systems/custom-formats/netboot.nix
@@ -15,8 +15,8 @@
       nuke-refs $out/kernel
     '';
     xnode_version = "0";
-    xnode_uuid = "BFA511IU2MV-RAZSDP7BBME";
-    xnode_access_token = "BmK6+mx7lHDS6whoQIAnh5QvvqRvXtYaSqHSV/Tqlyzilsw8q7frSAJ2kj8ja47r0we4UtrpzonCVxmPV3AUKA==";
+    xnode_uuid = "I5KMFECV11H-VX5K78G4P7I";
+    xnode_access_token = "Tah6WlMnal0mpka6ki8jHmoD9hhK9KXc81xyNjvSt1hm1nj74dlM4W8jPEdPdmSJD1JVba+eDHEceUysRZnplw==";
     ipxe_script = pkgs.writeTextFile {
       executable = false;
       name = "ipxe";
diff --git a/systems/netboot.nix b/systems/netboot.nix
index 44a5a6405f94..238b4df05905 100644
--- a/systems/netboot.nix
+++ b/systems/netboot.nix
@@ -21,7 +21,7 @@ let
           xnode = {
             admin = {
               enable = true;
-              remoteDir = "http://10.0.13.206:3003/xnodes/functions";
+              remoteDir = "https://dpl-staging.openmesh.network/xnodes/functions";
             };
           };
         };
@@ -50,7 +50,7 @@ let
                                 nixpkgs.config.allowUnfree = true;
                                 services.openmesh.xnode.admin = {
                                   enable = true;
-                                  remoteDir = "http://10.0.13.206:3003/xnodes/functions";
+                                  remoteDir = "https://dpl-staging.openmesh.network/xnodes/functions";
                                 };
                                 users.users = {
                                   "xnode" = {
