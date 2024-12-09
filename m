From: "Mitchell Pleune" <mitchpleune@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/iotop: optionally enable delayacct tracking in kernel
Date: Mon, 09 Dec 2024 04:16:05 +0000
Message-ID: <363452.patch.1b9b85556942@nixpkgs.nixlore.dev>
In-Reply-To: <363452@nixpkgs.nixlore.dev>
References: <363452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363452/commits/1b9b85556942e6cf3add12206d2acf7c313028ca
X-GitHub-Login: Pleune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since Linux commit e4042ad492357fa995921376462b04a025dd53b6 (May 2021)
this is disabled by default as it is "not used much."
---
 nixos/modules/programs/iotop.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/nixos/modules/programs/iotop.nix b/nixos/modules/programs/iotop.nix
index 1d18edf3d9f8..f985a9023862 100644
--- a/nixos/modules/programs/iotop.nix
+++ b/nixos/modules/programs/iotop.nix
@@ -12,9 +12,15 @@ in
   options = {
     programs.iotop = {
       enable = lib.mkEnableOption "iotop + setcap wrapper";
+
       package = lib.mkPackageOption pkgs "iotop" { example = "iotop-c"; };
+
+      enableDelayacct = lib.mkEnableOption ''
+        the task_delayacct kernel task delay accounting in order to show all
+        statistics'';
     };
   };
+
   config = lib.mkIf cfg.enable {
     security.wrappers.iotop = {
       owner = "root";
@@ -22,5 +28,7 @@ in
       capabilities = "cap_net_admin+p";
       source = lib.getExe cfg.package;
     };
+
+    boot.kernel.sysctl = lib.mkIf cfg.enableDelayacct { "kernel.task_delayacct" = 1; };
   };
 }
