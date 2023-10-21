From: "Kiara Grouwstra" <kiara@bij1.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] enable cardboard as a window-manager
Date: Sat, 21 Oct 2023 00:29:32 +0000
Message-ID: <262421.patch.2f1ed3929ac0@nixpkgs.nixlore.dev>
In-Reply-To: <262421@nixpkgs.nixlore.dev>
References: <262421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262421/commits/2f1ed3929ac01cf69dda82e2809dcde0e80e9038
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../x11/window-managers/cardboard.nix         | 24 +++++++++++++++++++
 .../services/x11/window-managers/default.nix  |  1 +
 2 files changed, 25 insertions(+)
 create mode 100644 nixos/modules/services/x11/window-managers/cardboard.nix

diff --git a/nixos/modules/services/x11/window-managers/cardboard.nix b/nixos/modules/services/x11/window-managers/cardboard.nix
new file mode 100644
index 000000000000..f7036e9c60ec
--- /dev/null
+++ b/nixos/modules/services/x11/window-managers/cardboard.nix
@@ -0,0 +1,24 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.xserver.windowManager.cardboard;
+in
+
+{
+  options = {
+    services.xserver.windowManager.cardboard.enable = mkEnableOption (lib.mdDoc "cardboard");
+  };
+
+  config = mkIf cfg.enable {
+    services.xserver.windowManager.session = singleton {
+      name = "cardboard";
+      start = ''
+        ${pkgs.cardboard}/bin/cardboard &
+        waitPID=$!
+      '';
+    };
+    environment.systemPackages = [ pkgs.cardboard ];
+  };
+}
diff --git a/nixos/modules/services/x11/window-managers/default.nix b/nixos/modules/services/x11/window-managers/default.nix
index e180f2693e0c..f05db2107d9c 100644
--- a/nixos/modules/services/x11/window-managers/default.nix
+++ b/nixos/modules/services/x11/window-managers/default.nix
@@ -12,6 +12,7 @@ in
     ./afterstep.nix
     ./berry.nix
     ./bspwm.nix
+    ./cardboard.nix
     ./cwm.nix
     ./clfswm.nix
     ./dk.nix
