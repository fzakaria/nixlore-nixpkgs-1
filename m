From: "Xano-verse" <alexcdelg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/21] nixos/modules/services/x11/window-managers: added sxwm option to services.xserver and enable option to sxwm Since sxwm is a window manager, this is needed to enable it as such
Date: Mon, 19 May 2025 12:09:43 +0000
Message-ID: <408696.patch.25e58fd6c775@nixpkgs.nixlore.dev>
In-Reply-To: <408696@nixpkgs.nixlore.dev>
References: <408696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408696/commits/25e58fd6c775db300f2c81d05aca32e5772b0b27
X-GitHub-Login: xan-verse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/window-managers/sxwm.nix     | 40 +++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 nixos/modules/services/x11/window-managers/sxwm.nix

diff --git a/nixos/modules/services/x11/window-managers/sxwm.nix b/nixos/modules/services/x11/window-managers/sxwm.nix
new file mode 100644
index 000000000000..9492c9c11ddc
--- /dev/null
+++ b/nixos/modules/services/x11/window-managers/sxwm.nix
@@ -0,0 +1,40 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+with lib;
+
+let
+
+  cfg = config.services.xserver.windowManager.sxwm;
+
+in
+
+{
+
+  ###### interface
+
+  options = {
+    services.xserver.windowManager.sxwm.enable = mkEnableOption "sxwm";
+  };
+
+  ###### implementation
+
+  config = mkIf cfg.enable {
+
+    services.xserver.windowManager.session = singleton {
+      name = "sxwm";
+      start = ''
+        ${pkgs.sxwm}/bin/sxwm &
+        waitPID=$!
+      '';
+    };
+
+    environment.systemPackages = [ pkgs.sxwm ];
+
+  };
+
+}
