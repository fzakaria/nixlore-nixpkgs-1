From: "iofq" <cjriddz@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] nixos/katrain: init module Adds a module for pkgs.katrain to govern katago patching behavior and additional dependencies
Date: Mon, 19 May 2025 04:16:20 +0000
Message-ID: <408590.patch.aacf830c9e9f@nixpkgs.nixlore.dev>
In-Reply-To: <408590@nixpkgs.nixlore.dev>
References: <408590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408590/commits/aacf830c9e9f4ab10428d69b4922577307c3efcb
X-GitHub-Login: iofq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix      |  1 +
 nixos/modules/programs/katrain.nix | 74 ++++++++++++++++++++++++++++++
 2 files changed, 75 insertions(+)
 create mode 100644 nixos/modules/programs/katrain.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index a78164c54ade..55af5c875739 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -247,6 +247,7 @@
   ./programs/joycond-cemuhook.nix
   ./programs/k3b.nix
   ./programs/k40-whisperer.nix
+  ./programs/katrain.nix
   ./programs/kbdlight.nix
   ./programs/kclock.nix
   ./programs/kde-pim.nix
diff --git a/nixos/modules/programs/katrain.nix b/nixos/modules/programs/katrain.nix
new file mode 100644
index 000000000000..cfbadbf4139a
--- /dev/null
+++ b/nixos/modules/programs/katrain.nix
@@ -0,0 +1,74 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.programs.katrain;
+in
+{
+  options.programs.katrain = {
+    enable = lib.mkEnableOption "katrain";
+
+    withXClip = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = "Whether to include xclip for copy-paste functions on X11";
+    };
+
+    withWlClipboard = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = "Whether to include wl-clipboard-x11 for copy-paste functions on Wayland";
+    };
+
+    katago = {
+      enable = lib.mkOption {
+        type = lib.types.bool;
+        default = true;
+        description = "Whether to include and patch katago into katrain";
+      };
+
+      package = lib.mkOption {
+        type = lib.types.nullOr lib.types.package;
+        default = null;
+        defaultText = "pkgs.katagoCPU";
+        description = "The katago package to patch into katrain";
+      };
+    };
+  };
+
+  config =
+    let
+      katagoPkg = if cfg.katago.package != null then cfg.katago.package else pkgs.katagoCPU;
+    in
+    lib.mkIf cfg.enable {
+      environment.systemPackages = [
+        (pkgs.katrain.overrideAttrs (
+          old:
+          (lib.optionalAttrs cfg.katago.enable {
+            patchPhase = ''
+              ${old.patchPhase or ""}
+              echo "patching katago binary path..."
+
+              substituteInPlace katrain/core/engine.py \
+                --replace-fail 'exe = self.get_engine_path(config.get("katago", "").strip())' \
+                'exe = self.get_engine_path("${katagoPkg}/bin/katago")'
+
+              substituteInPlace katrain/core/contribute_engine.py \
+                --replace-fail 'exe = self.get_engine_path(self.config.get("katago"))' \
+                'exe = self.get_engine_path("${katagoPkg}/bin/katago")'
+            '';
+          })
+          // {
+            propagatedBuildInputs =
+              (old.propagatedBuildInputs or [ ])
+              ++ lib.optionals cfg.katago.enable [ katagoPkg ]
+              ++ lib.optionals cfg.withXClip [ pkgs.xclip ]
+              ++ lib.optionals cfg.withWlClipboard [ pkgs.wl-clipboard-x11 ];
+          }
+        ))
+      ];
+    };
+}
