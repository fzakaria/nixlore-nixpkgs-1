From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] programs/kde-pim: init
Date: Sat, 27 Jul 2024 22:07:53 +0000
Message-ID: <330521.patch.e6dacc093c7f@nixpkgs.nixlore.dev>
In-Reply-To: <330521@nixpkgs.nixlore.dev>
References: <330521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330521/commits/e6dacc093c7f22b15a65620168a1b9ed911ddbdc
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit aa5ebae159f732012dc6164b08c14a97637c9a62)
---
 nixos/modules/module-list.nix      |  1 +
 nixos/modules/programs/kde-pim.nix | 30 ++++++++++++++++++++++++++++++
 2 files changed, 31 insertions(+)
 create mode 100644 nixos/modules/programs/kde-pim.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 0627c792680c..2479b219a3bc 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -214,6 +214,7 @@
   ./programs/java.nix
   ./programs/joycond-cemuhook.nix
   ./programs/k3b.nix
+  ./programs/kde-pim.nix
   ./programs/k40-whisperer.nix
   ./programs/kbdlight.nix
   ./programs/kclock.nix
diff --git a/nixos/modules/programs/kde-pim.nix b/nixos/modules/programs/kde-pim.nix
new file mode 100644
index 000000000000..af3c45b690c2
--- /dev/null
+++ b/nixos/modules/programs/kde-pim.nix
@@ -0,0 +1,30 @@
+{ config, lib, pkgs, ... }:
+
+let
+  cfg = config.programs.kde-pim;
+in
+{
+  options.programs.kde-pim = {
+    enable = lib.mkEnableOption "KDE PIM base packages";
+    kmail = lib.mkEnableOption "KMail";
+    kontact = lib.mkEnableOption "Kontact";
+    merkuro = lib.mkEnableOption "Merkuro";
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = with pkgs.kdePackages; [
+      # core packages
+      akonadi
+      kdepim-runtime
+    ] ++ lib.optionals cfg.kmail [
+      akonadiconsole
+      akonadi-search
+      kmail
+      kmail-account-wizard
+    ] ++ lib.optionals cfg.kontact [
+      kontact
+    ] ++ lib.optionals cfg.merkuro [
+      merkuro
+    ];
+  };
+}
