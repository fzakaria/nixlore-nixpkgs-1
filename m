From: "Patrizio Bekerle" <patrizio@bekerle.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/television: init module
Date: Fri, 11 Apr 2025 06:03:43 +0000
Message-ID: <397872.patch.4d3929d0b1d6@nixpkgs.nixlore.dev>
In-Reply-To: <397872@nixpkgs.nixlore.dev>
References: <397872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397872/commits/4d3929d0b1d65d5114c1c54f2fc797d254931d12
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Patrizio Bekerle <patrizio@bekerle.com>
---
 nixos/modules/module-list.nix         |  1 +
 nixos/modules/programs/television.nix | 42 +++++++++++++++++++++++++++
 2 files changed, 43 insertions(+)
 create mode 100644 nixos/modules/programs/television.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 51d1690ff9a1..77e5dff5f1c1 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -313,6 +313,7 @@
   ./programs/system-config-printer.nix
   ./programs/systemtap.nix
   ./programs/tcpdump.nix
+  ./programs/television.nix
   ./programs/thefuck.nix
   ./programs/thunar.nix
   ./programs/thunderbird.nix
diff --git a/nixos/modules/programs/television.nix b/nixos/modules/programs/television.nix
new file mode 100644
index 000000000000..1989df2b925b
--- /dev/null
+++ b/nixos/modules/programs/television.nix
@@ -0,0 +1,42 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  inherit (lib.options) mkEnableOption mkPackageOption;
+  inherit (lib.modules) mkIf;
+  inherit (lib.meta) getExe;
+
+  cfg = config.programs.television;
+in
+{
+  options.programs.television = {
+    enable = mkEnableOption "Blazingly fast general purpose fuzzy finder TUI";
+    package = mkPackageOption pkgs "television" { };
+
+    enableBashIntegration = mkEnableOption "Bash integration";
+    enableZshIntegration = mkEnableOption "Zsh integration";
+    enableFishIntegration = mkEnableOption "Fish integration";
+  };
+
+  config = mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+
+    programs = {
+      zsh.interactiveShellInit = mkIf cfg.enableZshIntegration ''
+        eval "$(${getExe cfg.package} init zsh)"
+      '';
+      bash.interactiveShellInit = mkIf cfg.enableBashIntegration ''
+        eval "$(${getExe cfg.package} init bash)"
+      '';
+      fish.interactiveShellInit = mkIf cfg.enableFishIntegration ''
+        ${getExe cfg.package} init fish | source
+      '';
+    };
+
+  };
+
+  meta.maintainers = with lib.maintainers; [ pbek ];
+}
