From: "Torben Schweren" <torben@schweren.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/inputmodule: init module
Date: Sat, 27 Apr 2024 19:58:22 +0000
Message-ID: <307293.patch.6cc454478df7@nixpkgs.nixlore.dev>
In-Reply-To: <307293@nixpkgs.nixlore.dev>
References: <307293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307293/commits/6cc454478df780595e9022abf553ab12ea6a5926
X-GitHub-Login: Kitt3120
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/inputmodule.nix | 15 +++++++++++++++
 nixos/modules/module-list.nix          |  1 +
 2 files changed, 16 insertions(+)
 create mode 100644 nixos/modules/hardware/inputmodule.nix

diff --git a/nixos/modules/hardware/inputmodule.nix b/nixos/modules/hardware/inputmodule.nix
new file mode 100644
index 000000000000..a563de4006dd
--- /dev/null
+++ b/nixos/modules/hardware/inputmodule.nix
@@ -0,0 +1,15 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+{
+  options.hardware.inputmodule.enable = lib.mkEnableOption ''Support for Framework input modules'';
+
+  config = lib.mkIf config.hardware.inputmodule.enable {
+    environment.systemPackages = [ pkgs.inputmodule-control ];
+    services.udev.packages = [ pkgs.inputmodule-control ];
+  };
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 2f0e4fe6fbca..8a3e8b898a9a 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -71,6 +71,7 @@
   ./hardware/hackrf.nix
   ./hardware/i2c.nix
   ./hardware/infiniband.nix
+  ./hardware/inputmodule.nix
   ./hardware/keyboard/qmk.nix
   ./hardware/keyboard/teck.nix
   ./hardware/keyboard/uhk.nix
