From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/kdesu: init
Date: Fri, 05 Jul 2024 10:08:20 +0000
Message-ID: <324779.patch.47c94f1d18b3@nixpkgs.nixlore.dev>
In-Reply-To: <324779@nixpkgs.nixlore.dev>
References: <324779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324779/commits/47c94f1d18b366adfefcd84caee48ce6e639b3ae
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix    |  1 +
 nixos/modules/programs/kdesu.nix | 25 +++++++++++++++++++++++++
 2 files changed, 26 insertions(+)
 create mode 100644 nixos/modules/programs/kdesu.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 868943512810..b8f10b1a7144 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -219,6 +219,7 @@
   ./programs/kbdlight.nix
   ./programs/kclock.nix
   ./programs/kdeconnect.nix
+  ./programs/kdesu.nix
   ./programs/ladybird.nix
   ./programs/lazygit.nix
   ./programs/kubeswitch.nix
diff --git a/nixos/modules/programs/kdesu.nix b/nixos/modules/programs/kdesu.nix
new file mode 100644
index 000000000000..57ce2c69330d
--- /dev/null
+++ b/nixos/modules/programs/kdesu.nix
@@ -0,0 +1,25 @@
+{ config, lib, pkgs, ... }:
+
+let
+  cfg = config.programs.kdesu;
+
+in
+{
+  options = {
+    programs.kdesu = {
+      enable = lib.mkEnableOption "kdesu with setuid wrapper";
+      package.kdesu = lib.mkPackageOption pkgs.kdePackages "kdesu" {};
+      package.kde-cli-tools = lib.mkPackageOption pkgs.kdePackages "kde-cli-tools" {};
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package.kde-cli-tools ];
+    security.wrappers.kdesud = {
+      setgid = true;
+      owner = "root";
+      group = "nogroup";
+      source = "${cfg.package.kdesu}/libexec/kf6/kdesud";
+    };
+  };
+}
