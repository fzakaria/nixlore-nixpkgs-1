From: "magic_rb" <richard@brezak.sk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] `nixos/tests/lightdm-sway`: init
Date: Tue, 15 Apr 2025 09:18:03 +0000
Message-ID: <398809.patch.ba5259530000@nixpkgs.nixlore.dev>
In-Reply-To: <398809@nixpkgs.nixlore.dev>
References: <398809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398809/commits/ba5259530000b99fb1f1c6e5b0d3c764f6ba0a13
X-GitHub-Login: MagicRB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The behavior of launching a UWSM wrapped Wayland session from LightDM, is a bit
finicky, so adding a test to make sure it doesn't regress seems best.

Signed-off-by: magic_rb <richard@brezak.sk>
---
 maintainers/maintainer-list.nix            |  6 +++
 nixos/tests/all-tests.nix                  |  1 +
 nixos/tests/lightdm-sway.nix               | 55 ++++++++++++++++++++++
 pkgs/by-name/li/lightdm/package.nix        |  2 +-
 pkgs/by-name/sw/sway-unwrapped/package.nix |  2 +-
 5 files changed, 64 insertions(+), 2 deletions(-)
 create mode 100644 nixos/tests/lightdm-sway.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 1ff85863e2a8..ede6fb1bcc76 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -15932,6 +15932,12 @@
     githubId = 1433367;
     name = "Marc Fontaine";
   };
+  magic_rb = {
+    name = "Richard Brežák";
+    matrix = "@magic_rb:redalder.org";
+    github = "magic_rb";
+    githubId = 8005463;
+  };
   magicquark = {
     name = "magicquark";
     github = "magicquark";
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 68b920a4dd41..1cd32f35923c 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -883,6 +883,7 @@ in
   libvirtd = runTest ./libvirtd.nix;
   lidarr = runTest ./lidarr.nix;
   lightdm = runTest ./lightdm.nix;
+  lightdm-sway = runTest ./lightdm-sway.nix;
   lighttpd = runTest ./lighttpd.nix;
   limesurvey = runTest ./limesurvey.nix;
   limine = import ./limine { inherit runTest; };
diff --git a/nixos/tests/lightdm-sway.nix b/nixos/tests/lightdm-sway.nix
new file mode 100644
index 000000000000..72dd1c598543
--- /dev/null
+++ b/nixos/tests/lightdm-sway.nix
@@ -0,0 +1,55 @@
+{ pkgs, ... }:
+{
+  name = "lightdm-sway";
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [ magic_rb ];
+  };
+
+  nodes.machine =
+    { ... }:
+    {
+      imports = [ ./common/user-account.nix ];
+      services.xserver.enable = true;
+      services.xserver.displayManager.lightdm.enable = true;
+      services.xserver.displayManager.extraSystemdAwareSessions = [ "sway-uwsm" ];
+      services.displayManager.defaultSession = "sway-uwsm";
+      environment.variables = {
+        "WLR_RENDERER" = "pixman";
+        "SWAYSOCK" = "/tmp/sway-ipc.sock";
+      };
+
+      # Need to switch to a different GPU driver than the default one (-vga std) so that Sway can launch:
+      virtualisation.qemu.options = [ "-vga none -device virtio-gpu-pci" ];
+
+      programs.sway.enable = true;
+
+      programs.uwsm = {
+        enable = true;
+
+        waylandCompositors.sway = {
+          prettyName = "sway";
+          comment = "Sway";
+          binPath = pkgs.lib.getExe' pkgs.sway "sway";
+        };
+      };
+    };
+
+  enableOCR = true;
+
+  testScript =
+    { nodes, ... }:
+    let
+      user = nodes.machine.config.users.users.alice;
+      uid = toString user.uid;
+
+      run = command: "su - ${user.name} -c 'WAYLAND_DISPLAY=wayland-0 ${command}'";
+    in
+    ''
+      start_all()
+      machine.wait_for_text("${user.description}")
+      machine.screenshot("lightdm")
+      machine.send_chars("${user.password}\n")
+      machine.wait_for_file("/run/user/${uid}/wayland-1")
+      machine.succeed("${run "swaymsg -t get_version"}")
+    '';
+}
diff --git a/pkgs/by-name/li/lightdm/package.nix b/pkgs/by-name/li/lightdm/package.nix
index 3b250902fc43..77ed7fdc5da9 100644
--- a/pkgs/by-name/li/lightdm/package.nix
+++ b/pkgs/by-name/li/lightdm/package.nix
@@ -125,7 +125,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     updateScript = nix-update-script { };
-    tests = { inherit (nixosTests) lightdm; };
+    tests = { inherit (nixosTests) lightdm lightdm-sway; };
   };
 
   meta = {
diff --git a/pkgs/by-name/sw/sway-unwrapped/package.nix b/pkgs/by-name/sw/sway-unwrapped/package.nix
index c24592fecc8f..d9da09d28e79 100644
--- a/pkgs/by-name/sw/sway-unwrapped/package.nix
+++ b/pkgs/by-name/sw/sway-unwrapped/package.nix
@@ -118,7 +118,7 @@ stdenv.mkDerivation (finalAttrs: {
       (mesonEnable "tray" finalAttrs.trayEnabled)
     ];
 
-  passthru.tests.basic = nixosTests.sway;
+  passthru.tests = { inherit (nixosTests) sway lightdm-sway; };
 
   meta = {
     description = "I3-compatible tiling Wayland compositor";
