From: "yakrobat" <yakrobat@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/18] Change xppen activation script to systemd oneshot
Date: Thu, 01 Feb 2024 22:52:02 +0000
Message-ID: <285660.patch.ed7e2a1b1603@nixpkgs.nixlore.dev>
In-Reply-To: <285660@nixpkgs.nixlore.dev>
References: <285660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285660/commits/ed7e2a1b1603ffd25622a6dc9592b3a9087687e2
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/xppen.nix | 32 ++++++++++++++++++++------------
 1 file changed, 20 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/programs/xppen.nix b/nixos/modules/programs/xppen.nix
index 5ed339dac949..90d50d845dfd 100644
--- a/nixos/modules/programs/xppen.nix
+++ b/nixos/modules/programs/xppen.nix
@@ -19,17 +19,25 @@ in
 
     services.udev.packages = [ cfg.package ];
 
-    system.activationScripts.xppen.text = with pkgs; ''
-      install -m 755 -d "/var/lib/pentablet/conf/xppen"
-
-      readarray -d "" files < <(find ${cfg.package}/usr/lib/pentablet/conf -type f -print0)
-
-      for file in "''${files[@]}"; do
-        file_new="/var''${file#${cfg.package + "/usr"}}"
-        if [ ! -f $file_new ]; then
-          install -m 666 "''$file" "''$file_new"
-        fi
-      done
-    '';
+    systemd.services.xppen-create-config-dir = {
+      wantedBy = [ "multi-user.target" ];
+      serviceConfig = {
+        Type = "oneshot";
+        TimeoutSec = 60;
+        ExecStart = pkgs.writeScript "xppen-create-config-dir" ''
+          #!${pkgs.bash}/bin/bash
+          install -m 755 -d "/var/lib/pentablet/conf/xppen"
+
+          readarray -d "" files < <(find ${cfg.package}/usr/lib/pentablet/conf -type f -print0)
+
+          for file in "''${files[@]}"; do
+            file_new="/var''${file#${cfg.package + "/usr"}}"
+            if [ ! -f $file_new ]; then
+              install -m 666 "''$file" "''$file_new"
+            fi
+          done
+        '';
+      };
+    };
   };
 }
