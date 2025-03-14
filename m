From: "Cryolitia PukNgae" <Cryolitia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/xpad-noone: init
Date: Fri, 14 Mar 2025 07:40:16 +0000
Message-ID: <389752.patch.c33e419dd184@nixpkgs.nixlore.dev>
In-Reply-To: <389752@nixpkgs.nixlore.dev>
References: <389752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389752/commits/c33e419dd18472ec29e966217a2a6128b7ad704f
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2505.section.md   |  2 ++
 nixos/modules/hardware/xpad-noone.nix         | 25 +++++++++++++++++++
 nixos/modules/module-list.nix                 |  1 +
 3 files changed, 28 insertions(+)
 create mode 100644 nixos/modules/hardware/xpad-noone.nix

diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index 745044d9d546..edb4b5a7a4dc 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -79,6 +79,8 @@
 
 - [Yggdrasil-Jumper](https://github.com/one-d-wide/yggdrasil-jumper) is an independent project that aims to transparently reduce latency of a connection over Yggdrasil network, utilizing NAT traversal to automatically bypass intermediary nodes.
 
+- [xpad-noone](https://github.com/medusalix/xpad-noone) is the original upstream xpad driver from the Linux kernel with support for Xbox One controllers removed， especially useful for people who want to use an XBox One controller under the xone driver and an Xbox 360 controller under the xpad driver at the same time. Available as [hardware.xpad-noone](options.html#hardware.xpad-noone).
+
 - [uMurmur](https://umurmur.net), minimalistic Mumble server primarily targeted to run on embedded computers. Available as [services.umurmur](options.html#opt-services.umurmur).
 
 - [Zenoh](https://zenoh.io/), a pub/sub/query protocol with low overhead. The Zenoh router daemon is available as [services.zenohd](options.html#opt-services.zenohd.enable)
diff --git a/nixos/modules/hardware/xpad-noone.nix b/nixos/modules/hardware/xpad-noone.nix
new file mode 100644
index 000000000000..b229f4fb4b27
--- /dev/null
+++ b/nixos/modules/hardware/xpad-noone.nix
@@ -0,0 +1,25 @@
+{
+  config,
+  lib,
+  ...
+}:
+
+let
+  cfg = config.hardware.xpad-noone;
+in
+{
+  options.hardware.xpad-noone = {
+    enable = lib.mkEnableOption "The Xpad driver from the Linux kernel with support for Xbox One controllers removed";
+  };
+
+  config = lib.mkIf cfg.enable {
+    boot = {
+      blacklistedKernelModules = [ "xpad" ];
+      extraModulePackages = with config.boot.kernelPackages; [ xpad-noone ];
+    };
+  };
+
+  meta = {
+    maintainers = with lib.maintainers; [ Cryolitia ];
+  };
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 719fce2f4e6c..55b06fe5f50d 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -122,6 +122,7 @@
   ./hardware/wooting.nix
   ./hardware/xone.nix
   ./hardware/xpadneo.nix
+  ./hardware/xpad-noone.nix
   ./i18n/input-method/default.nix
   ./i18n/input-method/fcitx5.nix
   ./i18n/input-method/hime.nix
