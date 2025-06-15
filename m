From: "Gurjaka" <esartia.gurika@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/tests/qtile-extras: add test for qtile-extras
Date: Sun, 15 Jun 2025 23:46:19 +0000
Message-ID: <417096.patch.203808d3ec06@nixpkgs.nixlore.dev>
In-Reply-To: <417096@nixpkgs.nixlore.dev>
References: <417096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417096/commits/203808d3ec06a5bc13845af9708fdc709da7d4cf
X-GitHub-Login: Gurjaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/qtile-extras/add-widget.patch     | 19 ++++++
 nixos/tests/qtile-extras/config.nix           | 27 +++++++++
 nixos/tests/qtile-extras/default.nix          | 58 +++++++++++++++++++
 .../python-modules/qtile-extras/default.nix   |  7 ++-
 5 files changed, 111 insertions(+), 1 deletion(-)
 create mode 100644 nixos/tests/qtile-extras/add-widget.patch
 create mode 100644 nixos/tests/qtile-extras/config.nix
 create mode 100644 nixos/tests/qtile-extras/default.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index cfff847baea5..420182c693f5 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1159,6 +1159,7 @@ in
   qgis-ltr = handleTest ./qgis.nix { package = pkgs.qgis-ltr; };
   qownnotes = runTest ./qownnotes.nix;
   qtile = runTestOn [ "x86_64-linux" "aarch64-linux" ] ./qtile.nix;
+  qtile-extras = runTestOn [ "x86_64-linux" "aarch64-linux" ] ./qtile-extras;
   quake3 = runTest ./quake3.nix;
   quicktun = runTest ./quicktun.nix;
   quickwit = runTest ./quickwit.nix;
diff --git a/nixos/tests/qtile-extras/add-widget.patch b/nixos/tests/qtile-extras/add-widget.patch
new file mode 100644
index 000000000000..622ba35a1999
--- /dev/null
+++ b/nixos/tests/qtile-extras/add-widget.patch
@@ -0,0 +1,19 @@
+--- a/config.py	2024-05-31 14:49:23.852287845 +0200
++++ b/config.py	2024-05-31 14:51:00.935182266 +0200
+@@ -29,6 +29,8 @@
+ from libqtile.lazy import lazy
+ from libqtile.utils import guess_terminal
+ 
++from qtile_extras import widget
++
+ mod = "mod4"
+ terminal = guess_terminal()
+ 
+@@ -162,6 +164,7 @@
+                 # NB Systray is incompatible with Wayland, consider using StatusNotifier instead
+                 # widget.StatusNotifier(),
+                 widget.Systray(),
++                widget.AnalogueClock(),
+                 widget.Clock(format="%Y-%m-%d %a %I:%M %p"),
+                 widget.QuickExit(),
+             ],
diff --git a/nixos/tests/qtile-extras/config.nix b/nixos/tests/qtile-extras/config.nix
new file mode 100644
index 000000000000..cd3d1b7024c1
--- /dev/null
+++ b/nixos/tests/qtile-extras/config.nix
@@ -0,0 +1,27 @@
+{
+  stdenvNoCC,
+  fetchurl,
+}:
+stdenvNoCC.mkDerivation {
+  name = "qtile-config";
+  version = "0.0.1";
+
+  src = fetchurl {
+    url = "https://raw.githubusercontent.com/qtile/qtile/v0.28.1/libqtile/resources/default_config.py";
+    hash = "sha256-Y5W277CWVNSi4BdgEW/f7Px/MMjnN9W9TDqdOncVwPc=";
+  };
+
+  prePatch = ''
+    cp $src config.py
+  '';
+
+  patches = [ ./add-widget.patch ];
+
+  dontUnpack = true;
+  dontBuild = true;
+
+  installPhase = ''
+    mkdir -p $out
+    cp config.py $out/config.py
+  '';
+}
diff --git a/nixos/tests/qtile-extras/default.nix b/nixos/tests/qtile-extras/default.nix
new file mode 100644
index 000000000000..2d78a83b640f
--- /dev/null
+++ b/nixos/tests/qtile-extras/default.nix
@@ -0,0 +1,58 @@
+{ lib, ... }:
+{
+  name = "qtile-extras";
+
+  meta = {
+    maintainers = with lib.maintainers; [
+      sigmanificient
+      gurjaka
+    ];
+  };
+
+  nodes.machine =
+    {
+      pkgs,
+      lib,
+      ...
+    }:
+    let
+      # We create a custom Qtile configuration file that adds a widget from
+      # qtile-extras to the bar. This ensure that the qtile-extras package
+      # also works, and that extraPackages behave as expected.
+      config-deriv = pkgs.callPackage ./config.nix { };
+    in
+    {
+      imports = [
+        ../common/x11.nix
+        ../common/user-account.nix
+      ];
+      test-support.displayManager.auto.user = "alice";
+
+      services.xserver.windowManager.qtile = {
+        enable = true;
+        configFile = "${config-deriv}/config.py";
+        extraPackages = ps: [ ps.qtile-extras ];
+      };
+
+      services.displayManager.defaultSession = lib.mkForce "qtile";
+
+      environment.systemPackages = [ pkgs.kitty ];
+    };
+
+  testScript = ''
+    with subtest("ensure x starts"):
+        machine.wait_for_x()
+        machine.wait_for_file("/home/alice/.Xauthority")
+        machine.succeed("xauth merge ~alice/.Xauthority")
+
+    with subtest("ensure client is available"):
+        machine.succeed("qtile --version")
+
+    with subtest("ensure we can open a new terminal"):
+        machine.sleep(2)
+        machine.send_key("meta_l-ret")
+        machine.wait_for_window(r"alice.*?machine")
+        machine.sleep(2)
+        machine.screenshot("terminal")
+  '';
+}
diff --git a/pkgs/development/python-modules/qtile-extras/default.nix b/pkgs/development/python-modules/qtile-extras/default.nix
index bc9352edcde3..86686dc27815 100644
--- a/pkgs/development/python-modules/qtile-extras/default.nix
+++ b/pkgs/development/python-modules/qtile-extras/default.nix
@@ -16,8 +16,8 @@
   requests,
   setuptools-scm,
   xorgserver,
+  nixosTests,
 }:
-
 buildPythonPackage rec {
   pname = "qtile-extras";
   version = "0.31.0";
@@ -84,6 +84,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "qtile_extras" ];
 
+  passthru = {
+    tests.qtile = nixosTests.qtile-extras;
+    providedSessions = [ "qtile" ];
+  };
+
   meta = with lib; {
     description = "Extra modules and widgets for the Qtile tiling window manager";
     homepage = "https://github.com/elParaguayo/qtile-extras";
