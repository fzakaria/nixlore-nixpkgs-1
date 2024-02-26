From: "Loutr_" <l.ta-ma@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fix(slskd): make configuration writable at runtime
Date: Mon, 26 Feb 2024 22:24:07 +0000
Message-ID: <291684.patch.c539dee9815e@nixpkgs.nixlore.dev>
In-Reply-To: <291684@nixpkgs.nixlore.dev>
References: <291684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291684/commits/c539dee9815ee060f2ff3f379775cc1c05785b12
X-GitHub-Login: ltmaujean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/slskd.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-apps/slskd.nix b/nixos/modules/services/web-apps/slskd.nix
index c792876e6f69..a3ebc3c9d1b3 100644
--- a/nixos/modules/services/web-apps/slskd.nix
+++ b/nixos/modules/services/web-apps/slskd.nix
@@ -266,9 +266,14 @@ in {
   config = let
     cfg = config.services.slskd;
 
-    confWithoutNullValues = (lib.filterAttrsRecursive (key: value: (builtins.tryEval value).success && value != null) cfg.settings);
+    filteredSettings = lib.filterAttrsRecursive (_: value: (builtins.tryEval value).success && value != null) cfg.settings;
+    settingsFile = settingsFormat.generate "slskd.yml" filteredSettings;
 
-    configurationYaml = settingsFormat.generate "slskd.yml" confWithoutNullValues;
+    # Install configuration file (to make it editable at runtime)
+    slskd-prestart = pkgs.writeShellScript "slskd-prestart" ''
+      set -eu
+      install -D -m 600 -o ${cfg.user} -g ${cfg.group} ${settingsFile} /var/lib/slskd/slsksd.yml
+    '';
 
   in lib.mkIf cfg.enable {
 
@@ -306,7 +311,8 @@ in {
         Group = cfg.group;
         EnvironmentFile = lib.mkIf (cfg.environmentFile != null) cfg.environmentFile;
         StateDirectory = "slskd";  # Creates /var/lib/slskd and manages permissions
-        ExecStart = "${cfg.package}/bin/slskd --app-dir /var/lib/slskd --config ${configurationYaml}";
+        ExecStartPre = "+" + slskd-prestart;
+        ExecStart = "${cfg.package}/bin/slskd --app-dir /var/lib/slskd --config /var/lib/slskd/slskd.yml";
         Restart = "on-failure";
         ReadOnlyPaths = map (d: builtins.elemAt (builtins.split "[^/]*(/.+)" d) 1) cfg.settings.shares.directories;
         ReadWritePaths =
