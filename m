From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] nixos/orca: init very simple module
Date: Mon, 02 Sep 2024 17:51:39 +0000
Message-ID: <339069.patch.64da401049ac@nixpkgs.nixlore.dev>
In-Reply-To: <339069@nixpkgs.nixlore.dev>
References: <339069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339069/commits/64da401049acb33e3d2001ac968a7c335c080a3c
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/services/accessibility/orca.nix | 25 +++++++++++++++++++
 2 files changed, 26 insertions(+)
 create mode 100644 nixos/modules/services/accessibility/orca.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 59ff758bde82..f94b1368ac69 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -363,6 +363,7 @@
   ./security/systemd-confinement.nix
   ./security/tpm2.nix
   ./security/wrappers/default.nix
+  ./services/accessibility/orca.nix
   ./services/accessibility/speechd.nix
   ./services/admin/docuum.nix
   ./services/admin/meshcentral.nix
diff --git a/nixos/modules/services/accessibility/orca.nix b/nixos/modules/services/accessibility/orca.nix
new file mode 100644
index 000000000000..4487afba103c
--- /dev/null
+++ b/nixos/modules/services/accessibility/orca.nix
@@ -0,0 +1,25 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.orca;
+  inherit (lib)
+    mkEnableOption
+    mkIf
+    mkPackageOption
+    ;
+in
+{
+  options.services.orca = {
+    enable = mkEnableOption "Orca screen reader";
+    package = mkPackageOption pkgs "orca" { };
+  };
+
+  config = mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+    services.speechd.enable = true;
+  };
+}
