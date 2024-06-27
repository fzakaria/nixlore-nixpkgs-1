From: "RMT" <d.rong@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] add mkRenamedOptionModule
Date: Thu, 27 Jun 2024 11:41:08 +0000
Message-ID: <322884.patch.56ba3edea0a6@nixpkgs.nixlore.dev>
In-Reply-To: <322884@nixpkgs.nixlore.dev>
References: <322884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322884/commits/56ba3edea0a6ef9d1e6f5ab3bc8381ecb00b28c5
X-GitHub-Login: RMTT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/cluster/rke2/default.nix | 24 +++++++++++--------
 1 file changed, 14 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/cluster/rke2/default.nix b/nixos/modules/services/cluster/rke2/default.nix
index 9ee85ace6d6a..1acf5b33c6d6 100644
--- a/nixos/modules/services/cluster/rke2/default.nix
+++ b/nixos/modules/services/cluster/rke2/default.nix
@@ -5,7 +5,9 @@ let
   cfg = config.services.rke2;
 in
 {
-  imports = [ ];
+  imports = [
+    (mkRenamedOptionModule [ "services" "rke2" "configPath" ] [ "services" "rke2" "configFile" ])
+  ];
 
   options.services.rke2 = {
     enable = mkEnableOption "rke2";
@@ -296,15 +298,17 @@ in
           ++ (optional cfg.cisHardening "--profile=${if cfg.package.version >= "1.25" then "cis-1.23" else "cis-1.6"}")
           ++ cfg.extraFlags
         )}";
-        ExecStopPost = let
-          killProcess = pkgs.writeScript "kill-process.sh" ''
-            #! ${pkgs.runtimeShell}
-            /run/current-system/systemd/bin/systemd-cgls /system.slice/$1 | \
-            ${pkgs.gnugrep}/bin/grep -Eo '[0-9]+ (containerd|kubelet)' | \
-            ${pkgs.gawk}/bin/awk '{print $1}' | \
-            ${pkgs.findutils}/bin/xargs -r ${pkgs.util-linux}/bin/kill
-          '';
-        in "-${killProcess} %n";
+        ExecStopPost =
+          let
+            killProcess = pkgs.writeScript "kill-process.sh" ''
+              #! ${pkgs.runtimeShell}
+              /run/current-system/systemd/bin/systemd-cgls /system.slice/$1 | \
+              ${pkgs.gnugrep}/bin/grep -Eo '[0-9]+ (containerd|kubelet)' | \
+              ${pkgs.gawk}/bin/awk '{print $1}' | \
+              ${pkgs.findutils}/bin/xargs -r ${pkgs.util-linux}/bin/kill
+            '';
+          in
+          "-${killProcess} %n";
       };
     };
   };
