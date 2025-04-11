From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/iotop: make package overridable
Date: Fri, 11 Apr 2025 12:22:44 +0000
Message-ID: <397921.patch.b35b54bf07bb@nixpkgs.nixlore.dev>
In-Reply-To: <397921@nixpkgs.nixlore.dev>
References: <397921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397921/commits/b35b54bf07bb1e834dd922369a72ad7683f97911
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/iotop.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/iotop.nix b/nixos/modules/programs/iotop.nix
index 39284e960923..1d18edf3d9f8 100644
--- a/nixos/modules/programs/iotop.nix
+++ b/nixos/modules/programs/iotop.nix
@@ -10,14 +10,17 @@ let
 in
 {
   options = {
-    programs.iotop.enable = lib.mkEnableOption "iotop + setcap wrapper";
+    programs.iotop = {
+      enable = lib.mkEnableOption "iotop + setcap wrapper";
+      package = lib.mkPackageOption pkgs "iotop" { example = "iotop-c"; };
+    };
   };
   config = lib.mkIf cfg.enable {
     security.wrappers.iotop = {
       owner = "root";
       group = "root";
       capabilities = "cap_net_admin+p";
-      source = "${pkgs.iotop}/bin/iotop";
+      source = lib.getExe cfg.package;
     };
   };
 }
