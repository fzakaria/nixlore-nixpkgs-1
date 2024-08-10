From: "networkException" <git@nwex.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/chromium: make package option nullable
Date: Sat, 10 Aug 2024 13:44:22 +0000
Message-ID: <333685.patch.f1348dbff368@nixpkgs.nixlore.dev>
In-Reply-To: <333685@nixpkgs.nixlore.dev>
References: <333685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333685/commits/f1348dbff368ccde614a062fa61643e51cff0bdb
X-GitHub-Login: networkException
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

configuring a chromium binary in home-manager is common,
as such we want to allow opting out of setting a package
in the system's path as well.

See 93b6400ff55782bdcdc68df89168fe498ae6494a
---
 nixos/doc/manual/release-notes/rl-2411.section.md | 3 +++
 nixos/modules/programs/chromium.nix               | 4 ++--
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index b7c344893a60..9ac2ea926a92 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -345,6 +345,9 @@
   - Nemo is now built with gtk-layer-shell support, note that for now it will be expected to see nemo-desktop
     listed as a regular entry in Cinnamon Wayland session's window list applet.
 
+- `programs.chromium` now defaults to adding a chromium binary to the path, this might not be desireble when also configuring chromium
+  with home-manager as two binaries would be in the system then. You can turn this behavior off by setting `programs.chromium.package = null`
+
 - `restic` module now has an option for inhibiting system sleep while backups are running, defaulting to off (not inhibiting sleep), available as [`services.restic.backups.<name>.inhibitsSleep`](#opt-services.restic.backups._name_.inhibitsSleep).
 
 - Support for *runner registration tokens* has been [deprecated](https://gitlab.com/gitlab-org/gitlab/-/issues/380872)
diff --git a/nixos/modules/programs/chromium.nix b/nixos/modules/programs/chromium.nix
index 298a2197effa..0971a3b78158 100644
--- a/nixos/modules/programs/chromium.nix
+++ b/nixos/modules/programs/chromium.nix
@@ -19,7 +19,7 @@ in
     programs.chromium = {
       enable = lib.mkEnableOption "{command}`chromium` policies";
 
-      package = lib.mkPackageOption pkgs "chromium" { };
+      package = lib.mkPackageOption pkgs "chromium" { nullable = true; };
 
       enablePlasmaBrowserIntegration = lib.mkEnableOption "Native Messaging Host for Plasma Browser Integration";
 
@@ -122,7 +122,7 @@ in
   ###### implementation
 
   config = lib.mkIf cfg.enable {
-    environment.systemPackages = [ cfg.package ];
+    environment.systemPackages = lib.optional (cfg.package != null) cfg.package;
     environment.etc = {
       # for chromium
       "chromium/native-messaging-hosts/org.kde.plasma.browser_integration.json" = lib.mkIf cfg.enablePlasmaBrowserIntegration
