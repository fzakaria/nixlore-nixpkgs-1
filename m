From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] nixos/mbrola: init
Date: Sat, 06 Jul 2024 21:45:34 +0000
Message-ID: <325124.patch.5789376b0343@nixpkgs.nixlore.dev>
In-Reply-To: <325124@nixpkgs.nixlore.dev>
References: <325124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325124/commits/5789376b03436de416e9819e351dd672da96ef33
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix            |  1 +
 nixos/modules/programs/mbrola-voices.nix | 30 ++++++++++++++++++++++++
 2 files changed, 31 insertions(+)
 create mode 100644 nixos/modules/programs/mbrola-voices.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index b4c9faeef29e..380f4c6d6232 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -225,6 +225,7 @@
   ./programs/liboping.nix
   ./programs/light.nix
   ./programs/mdevctl.nix
+  ./programs/mbrola-voices.nix
   ./programs/mepo.nix
   ./programs/mininet.nix
   ./programs/minipro.nix
diff --git a/nixos/modules/programs/mbrola-voices.nix b/nixos/modules/programs/mbrola-voices.nix
new file mode 100644
index 000000000000..2def0e9888bd
--- /dev/null
+++ b/nixos/modules/programs/mbrola-voices.nix
@@ -0,0 +1,30 @@
+{
+  pkgs,
+  config,
+  lib,
+  ...
+}:
+
+let
+  cfg = config.programs.mbrola-voices;
+in
+{
+  options.programs.mbrola-voices = {
+    enable = lib.mkEnableOption "link MBROLA speech synthesizer voices installed through [](#opt-environment.systemPackages)";
+
+    installDefault = lib.mkOption {
+      description = "Whether to install default MBROLA voices";
+      type = lib.types.bool;
+      default = cfg.enable;
+      defaultText = "config.programs.mbrola-voices.enable";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = lib.optionals cfg.installDefault [
+      pkgs.mbrola-voices
+    ];
+
+    environment.pathsToLink = [ "/share/mbrola" ];
+  };
+}
