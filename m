From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/libjaylink: init module
Date: Wed, 19 Feb 2025 23:47:45 +0000
Message-ID: <383510.patch.ccf62ebbb6c8@nixpkgs.nixlore.dev>
In-Reply-To: <383510@nixpkgs.nixlore.dev>
References: <383510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383510/commits/ccf62ebbb6c8739f6eabd7a01cca9d81a403134e
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By enabling this module, the jlink system group is created and udev
rules from the libjaylink package are enabled. Read-/Write access is
granted to the members of the jlink group and to seat sessions.

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 nixos/modules/hardware/libjaylink.nix | 27 +++++++++++++++++++++++++++
 nixos/modules/module-list.nix         |  1 +
 2 files changed, 28 insertions(+)
 create mode 100644 nixos/modules/hardware/libjaylink.nix

diff --git a/nixos/modules/hardware/libjaylink.nix b/nixos/modules/hardware/libjaylink.nix
new file mode 100644
index 000000000000..0eb531e97926
--- /dev/null
+++ b/nixos/modules/hardware/libjaylink.nix
@@ -0,0 +1,27 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.hardware.libjaylink;
+in
+{
+  options.hardware.libjaylink = {
+    enable = lib.mkEnableOption ''
+      udev rules for devices supported by libjaylink.
+      Add users to the `jlink` group in order to grant
+      them access
+    '';
+    package = lib.mkPackageOption pkgs "libjaylink" { };
+  };
+
+  config = lib.mkIf cfg.enable {
+    users.groups.jlink = { };
+    services.udev.packages = [ cfg.package ];
+  };
+
+  meta.maintainers = with lib.maintainers; [ felixsinger ];
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 8b0f482e197c..719fce2f4e6c 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -80,6 +80,7 @@
   ./hardware/ksm.nix
   ./hardware/ledger.nix
   ./hardware/libftdi.nix
+  ./hardware/libjaylink.nix
   ./hardware/logitech.nix
   ./hardware/mcelog.nix
   ./hardware/network/ath-user-regd.nix
