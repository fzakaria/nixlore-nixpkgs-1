From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/chrome-remote-desktop: init
Date: Tue, 23 Jan 2024 19:08:09 +0000
Message-ID: <283285.patch.e1c8a3c61708@nixpkgs.nixlore.dev>
In-Reply-To: <283285@nixpkgs.nixlore.dev>
References: <283285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283285/commits/e1c8a3c6170851dd9cb33c3fc2db3c1fe18a6de3
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 .../programs/chrome-remote-desktop.nix        | 42 +++++++++++++++++++
 2 files changed, 43 insertions(+)
 create mode 100644 nixos/modules/programs/chrome-remote-desktop.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 2552ca6fa0f5..b9577cfb3853 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -157,6 +157,7 @@
   ./programs/ccache.nix
   ./programs/cdemu.nix
   ./programs/cfs-zen-tweaks.nix
+  ./programs/chrome-remote-desktop.nix
   ./programs/chromium.nix
   ./programs/clash-verge.nix
   ./programs/cnping.nix
diff --git a/nixos/modules/programs/chrome-remote-desktop.nix b/nixos/modules/programs/chrome-remote-desktop.nix
new file mode 100644
index 000000000000..cd541d9e0a4d
--- /dev/null
+++ b/nixos/modules/programs/chrome-remote-desktop.nix
@@ -0,0 +1,42 @@
+{ lib, config, pkgs, ... }:
+
+let
+  cfg = config.programs.chrome-remote-desktop;
+in
+{
+  options.programs.chrome-remote-desktop = {
+    enable = lib.mkEnableOption "Chrome Remote Desktop";
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment = {
+      etc = {
+        "chromium/native-messaging-hosts/com.google.chrome.remote_assistance.json".source = "${pkgs.chrome-remote-desktop}/etc/opt/chrome/native-messaging-hosts/com.google.chrome.remote_assistance.json";
+        "chromium/native-messaging-hosts/com.google.chrome.remote_desktop.json".source = "${pkgs.chrome-remote-desktop}/etc/opt/chrome/native-messaging-hosts/com.google.chrome.remote_desktop.json";
+      };
+      systemPackages = [ pkgs.chrome-remote-desktop ];
+    };
+
+    security = {
+      wrappers.crd-user-session = {
+        setuid = true;
+        owner = "root";
+        group = "root";
+        source = "${pkgs.chrome-remote-desktop}/opt/google/chrome-remote-desktop/user-session";
+      };
+
+      pam.services.chrome-remote-desktop.text = ''
+        auth        required    pam_unix.so
+        account     required    pam_unix.so
+        password    required    pam_unix.so
+        session     required    pam_unix.so
+      '';
+    };
+
+    users.groups.chrome-remote-desktop = { };
+
+    systemd.packages = [
+      pkgs.chrome-remote-desktop
+    ];
+  };
+}
