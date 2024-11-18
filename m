From: "Kamron Bhavnagri" <kamwithk@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] navidrome: option for credentials file
Date: Mon, 18 Nov 2024 10:41:01 +0000
Message-ID: <356919.patch.4781681dc691@nixpkgs.nixlore.dev>
In-Reply-To: <356919@nixpkgs.nixlore.dev>
References: <356919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356919/commits/4781681dc6910925eb90eff16549f2e4cbabdb2f
X-GitHub-Login: KamWithK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Credential file option for usage with secret managers
Needed to remove chroot, so Navidrome directory options changed
Mount APIVFS option also set
---
 nixos/modules/services/audio/navidrome.nix | 44 +++++++++++++++++++---
 1 file changed, 38 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/audio/navidrome.nix b/nixos/modules/services/audio/navidrome.nix
index c3540196c7a3..ba0c3fad9249 100644
--- a/nixos/modules/services/audio/navidrome.nix
+++ b/nixos/modules/services/audio/navidrome.nix
@@ -17,6 +17,7 @@ let
     port
     str
     submodule
+    path
     ;
   cfg = config.services.navidrome;
   settingsFormat = pkgs.formats.json { };
@@ -60,6 +61,17 @@ in
         description = "Configuration for Navidrome, see <https://www.navidrome.org/docs/usage/configuration-options/> for supported values.";
       };
 
+      credentialsFile = mkOption {
+        type = path;
+        description = ''
+          Path to a JSON file to be merged with the settings.
+          Useful to merge a file which is better kept out of the Nix store
+          to set secret config parameters like api keys.
+        '';
+        default = "/dev/null";
+        example = "/var/lib/secrets/navidrome/settings.json";
+      };
+
       user = mkOption {
         type = str;
         default = "navidrome";
@@ -90,8 +102,16 @@ in
     let
       inherit (lib) mkIf optional getExe;
       WorkingDirectory = "/var/lib/navidrome";
+      rootDir = "/run/navidrome";
+      settingsFile = settingsFormat.generate "navidrome.json" cfg.settings;
     in
     mkIf cfg.enable {
+      system.activationScripts = {
+        navidrome-demon = ''
+          install -d -m 700 '${WorkingDirectory}'
+          chown -R '${cfg.user}:${cfg.group}' ${WorkingDirectory}
+        '';
+      };
       systemd = {
         tmpfiles.settings.navidromeDirs = {
           "${cfg.settings.DataFolder or WorkingDirectory}"."d" = {
@@ -108,19 +128,31 @@ in
           after = [ "network.target" ];
           wantedBy = [ "multi-user.target" ];
           serviceConfig = {
+            ExecStartPre = [
+              (
+                "+"
+                + pkgs.writeShellScript "navidrome-prestart" ''
+                  ${pkgs.jq}/bin/jq --slurp add ${settingsFile} '${cfg.credentialsFile}' |
+                  install -D -m 600 -o '${cfg.user}' -g '${cfg.group}' /dev/stdin "${rootDir}/settings.json"
+                ''
+              )
+            ];
             ExecStart = ''
-              ${getExe cfg.package} --configfile ${settingsFormat.generate "navidrome.json" cfg.settings}
+              ${getExe cfg.package} --configfile %t/navidrome/settings.json
             '';
             EnvironmentFile = lib.mkIf (cfg.environmentFile != null) [ cfg.environmentFile ];
             User = cfg.user;
             Group = cfg.group;
-            StateDirectory = "navidrome";
+            StateDirectory = baseNameOf rootDir;
+            RuntimeDirectory = baseNameOf rootDir;
             inherit WorkingDirectory;
-            RuntimeDirectory = "navidrome";
-            RootDirectory = "/run/navidrome";
-            ReadWritePaths = "";
+            MountAPIVFS = true;
             BindPaths =
-              optional (cfg.settings ? DataFolder) cfg.settings.DataFolder
+              [
+                "${WorkingDirectory}"
+                "/run"
+              ]
+              ++ optional (cfg.settings ? DataFolder) cfg.settings.DataFolder
               ++ optional (cfg.settings ? CacheFolder) cfg.settings.CacheFolder;
             BindReadOnlyPaths =
               [
