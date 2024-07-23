From: "gusgibbon" <gusgibbon@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/openfoam: init
Date: Tue, 23 Jul 2024 22:53:46 +0000
Message-ID: <329527.patch.07ba4b68bad1@nixpkgs.nixlore.dev>
In-Reply-To: <329527@nixpkgs.nixlore.dev>
References: <329527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329527/commits/07ba4b68bad1931618851055077ed20d677b81ed
X-GitHub-Login: gusgibbon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2411.section.md   |  2 ++
 nixos/modules/programs/openfoam.nix           | 29 +++++++++++++++++++
 2 files changed, 31 insertions(+)
 create mode 100644 nixos/modules/programs/openfoam.nix

diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index 84a5b01212ce..3d5e516f6fde 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -87,6 +87,8 @@
 
 - [UWSM](https://github.com/Vladimir-csp/uwsm), a wayland session manager to wrap Wayland Compositors into useful systemd units such as `graphical-session.target`. Available as [programs.uwsm](#opt-programs.uwsm.enable).
 
+- [OpenFOAM](https://github.com/OpenFOAM/OpenFOAM-12), An open source computational fluid dynamics toolkit. Available as [programs.openfoam](options.html#opt-programs.openfoam.enable).
+
 - [Open-WebUI](https://github.com/open-webui/open-webui), a user-friendly WebUI
   for LLMs. Available as [services.open-webui](#opt-services.open-webui.enable)
   service.
diff --git a/nixos/modules/programs/openfoam.nix b/nixos/modules/programs/openfoam.nix
new file mode 100644
index 000000000000..45532fb8dfdf
--- /dev/null
+++ b/nixos/modules/programs/openfoam.nix
@@ -0,0 +1,29 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.programs.openfoam;
+in
+{
+  meta.maintainers = with lib.maintainers; [ gusgibbon ];
+
+  options.programs.openfoam = {
+    enable = lib.mkEnableOption "Open source computational fluid dynamics toolkit";
+    package = lib.mkPackageOption pkgs "openfoam-org" { };
+  };
+  config = {
+    environment = lib.mkIf cfg.enable {
+      # This may change in the future to allow use of this module with the openfoam.com fork
+      interactiveShellInit = ''
+        alias ofoam="source ${cfg.package}/opt/OpenFOAM-12/etc/bashrc"
+      '';
+      systemPackages = with pkgs; [
+        mpi
+        mpi.dev
+      ];
+    };
+  };
+}
