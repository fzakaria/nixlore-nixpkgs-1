From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/libftdi: Init module
Date: Thu, 20 Feb 2025 02:11:55 +0000
Message-ID: <383534.patch.77a9e5d15549@nixpkgs.nixlore.dev>
In-Reply-To: <383534@nixpkgs.nixlore.dev>
References: <383534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383534/commits/77a9e5d15549aa546018826c78cb9b7ecd93e646
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By enabling this module, the ftdi system group is created and udev
rules from the libftdi package are enabled. Read-/Write access is
granted to the members of the ftdi group and to seat sessions.

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 nixos/modules/hardware/libftdi.nix | 23 +++++++++++++++++++++++
 nixos/modules/module-list.nix      |  1 +
 2 files changed, 24 insertions(+)
 create mode 100644 nixos/modules/hardware/libftdi.nix

diff --git a/nixos/modules/hardware/libftdi.nix b/nixos/modules/hardware/libftdi.nix
new file mode 100644
index 000000000000..b79e2ff8c257
--- /dev/null
+++ b/nixos/modules/hardware/libftdi.nix
@@ -0,0 +1,23 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.hardware.libftdi;
+in
+{
+  options.hardware.libftdi = {
+    enable = lib.mkEnableOption "udev rules for devices supported by libftdi";
+    package = lib.mkPackageOption pkgs "libftdi1" { };
+  };
+
+  config = lib.mkIf cfg.enable {
+    users.groups.ftdi = { };
+    services.udev.packages = [ cfg.package ];
+  };
+
+  meta.maintainers = with lib.maintainers; [ felixsinger ];
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 0c7cd28ccf69..9109f068bc0a 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -78,6 +78,7 @@
   ./hardware/keyboard/zsa.nix
   ./hardware/ksm.nix
   ./hardware/ledger.nix
+  ./hardware/libftdi.nix
   ./hardware/logitech.nix
   ./hardware/mcelog.nix
   ./hardware/network/ath-user-regd.nix
