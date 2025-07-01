From: "Gurjaka" <esartia.gurika@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixosTests.{qtile,qtile-extras}: Seperate to distint tests
Date: Tue, 01 Jul 2025 08:38:55 +0000
Message-ID: <421427.patch.9200c874c54a@nixpkgs.nixlore.dev>
In-Reply-To: <421427@nixpkgs.nixlore.dev>
References: <421427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421427/commits/9200c874c54a477c6e5060f67de7dff3d56f5405
X-GitHub-Login: Gurjaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                     |  3 +-
 nixos/tests/qtile-extras/add-widget.patch     | 19 +++++++
 nixos/tests/qtile-extras/config.nix           | 27 +++++++++
 nixos/tests/qtile-extras/default.nix          | 56 +++++++++++++++++++
 nixos/tests/qtile.nix                         | 46 +++++++++++++++
 nixos/tests/qtile/add-widget.patch            | 19 -------
 nixos/tests/qtile/config.nix                  | 24 --------
 nixos/tests/qtile/default.nix                 | 52 -----------------
 .../python-modules/qtile-extras/default.nix   |  4 +-
 9 files changed, 153 insertions(+), 97 deletions(-)
 create mode 100644 nixos/tests/qtile-extras/add-widget.patch
 create mode 100644 nixos/tests/qtile-extras/config.nix
 create mode 100644 nixos/tests/qtile-extras/default.nix
 create mode 100644 nixos/tests/qtile.nix
 delete mode 100644 nixos/tests/qtile/add-widget.patch
 delete mode 100644 nixos/tests/qtile/config.nix
 delete mode 100644 nixos/tests/qtile/default.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 76867b74b49d..99ddff4a4813 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1250,7 +1250,8 @@ in
   qgis = handleTest ./qgis.nix { package = pkgs.qgis; };
   qgis-ltr = handleTest ./qgis.nix { package = pkgs.qgis-ltr; };
   qownnotes = runTest ./qownnotes.nix;
-  qtile = runTestOn [ "x86_64-linux" "aarch64-linux" ] ./qtile/default.nix;
+  qtile = runTestOn [ "x86_64-linux" "aarch64-linux" ] ./qtile.nix;
+  qtile-extras = runTestOn [ "x86_64-linux" "aarch64-linux" ] ./qtile-extras/default.nix;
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
index 000000000000..b3756b1fe449
--- /dev/null
+++ b/nixos/tests/qtile-extras/config.nix
@@ -0,0 +1,27 @@
+{
+  stdenvNoCC,
+  fetchurl,
+}:
+stdenvNoCC.mkDerivation {
+  name = "qtile-extras-config";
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
index 000000000000..de2a17db1fbf
--- /dev/null
+++ b/nixos/tests/qtile-extras/default.nix
@@ -0,0 +1,56 @@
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
+        machine.send_key("meta_l-ret")
+        machine.wait_for_window(r"alice.*?machine")
+        machine.screenshot("terminal")
+  '';
+}
diff --git a/nixos/tests/qtile.nix b/nixos/tests/qtile.nix
new file mode 100644
index 000000000000..55c4a4769aa1
--- /dev/null
+++ b/nixos/tests/qtile.nix
@@ -0,0 +1,46 @@
+{ lib, ... }:
+{
+  name = "qtile";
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
+    {
+      imports = [
+        ./common/x11.nix
+        ./common/user-account.nix
+      ];
+      test-support.displayManager.auto.user = "alice";
+
+      services.xserver.windowManager.qtile.enable = true;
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
+        machine.send_key("meta_l-ret")
+        machine.wait_for_window(r"alice.*?machine")
+        machine.screenshot("terminal")
+  '';
+}
diff --git a/nixos/tests/qtile/add-widget.patch b/nixos/tests/qtile/add-widget.patch
deleted file mode 100644
index 622ba35a1999..000000000000
--- a/nixos/tests/qtile/add-widget.patch
+++ /dev/null
@@ -1,19 +0,0 @@
---- a/config.py	2024-05-31 14:49:23.852287845 +0200
-+++ b/config.py	2024-05-31 14:51:00.935182266 +0200
-@@ -29,6 +29,8 @@
- from libqtile.lazy import lazy
- from libqtile.utils import guess_terminal
- 
-+from qtile_extras import widget
-+
- mod = "mod4"
- terminal = guess_terminal()
- 
-@@ -162,6 +164,7 @@
-                 # NB Systray is incompatible with Wayland, consider using StatusNotifier instead
-                 # widget.StatusNotifier(),
-                 widget.Systray(),
-+                widget.AnalogueClock(),
-                 widget.Clock(format="%Y-%m-%d %a %I:%M %p"),
-                 widget.QuickExit(),
-             ],
diff --git a/nixos/tests/qtile/config.nix b/nixos/tests/qtile/config.nix
deleted file mode 100644
index 2536b9e2a8ae..000000000000
--- a/nixos/tests/qtile/config.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{ stdenvNoCC, fetchurl }:
-stdenvNoCC.mkDerivation {
-  name = "qtile-config";
-  version = "0.0.1";
-
-  src = fetchurl {
-    url = "https://raw.githubusercontent.com/qtile/qtile/v0.28.1/libqtile/resources/default_config.py";
-    hash = "sha256-Y5W277CWVNSi4BdgEW/f7Px/MMjnN9W9TDqdOncVwPc=";
-  };
-
-  prePatch = ''
-    cp $src config.py
-  '';
-
-  patches = [ ./add-widget.patch ];
-
-  dontUnpack = true;
-  dontBuild = true;
-
-  installPhase = ''
-    mkdir -p $out
-    cp config.py $out/config.py
-  '';
-}
diff --git a/nixos/tests/qtile/default.nix b/nixos/tests/qtile/default.nix
deleted file mode 100644
index edd2cb3409da..000000000000
--- a/nixos/tests/qtile/default.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{ lib, ... }:
-{
-  name = "qtile";
-
-  meta = {
-    maintainers = with lib.maintainers; [ sigmanificient ];
-  };
-
-  nodes.machine =
-    { pkgs, lib, ... }:
-    let
-      # We create a custom Qtile configuration file that adds a widget from
-      # qtile-extras to the bar. This ensure that the qtile-extras package
-      # also works, and that extraPackages behave as expected.
-
-      config-deriv = pkgs.callPackage ./config.nix { };
-    in
-    {
-      imports = [
-        ../common/x11.nix
-        ../common/user-account.nix
-      ];
-      test-support.displayManager.auto.user = "alice";
-
-      services.xserver.windowManager.qtile = {
-        enable = true;
-        configFile = "${config-deriv}/config.py";
-        extraPackages = ps: [ ps.qtile-extras ];
-      };
-
-      services.displayManager.defaultSession = lib.mkForce "qtile";
-
-      environment.systemPackages = [ pkgs.kitty ];
-    };
-
-  testScript = ''
-    with subtest("ensure x starts"):
-        machine.wait_for_x()
-        machine.wait_for_file("/home/alice/.Xauthority")
-        machine.succeed("xauth merge ~alice/.Xauthority")
-
-    with subtest("ensure client is available"):
-        machine.succeed("qtile --version")
-
-    with subtest("ensure we can open a new terminal"):
-        machine.sleep(2)
-        machine.send_key("meta_l-ret")
-        machine.wait_for_window(r"alice.*?machine")
-        machine.sleep(2)
-        machine.screenshot("terminal")
-  '';
-}
diff --git a/pkgs/development/python-modules/qtile-extras/default.nix b/pkgs/development/python-modules/qtile-extras/default.nix
index 5162bb758304..2f99629d1164 100644
--- a/pkgs/development/python-modules/qtile-extras/default.nix
+++ b/pkgs/development/python-modules/qtile-extras/default.nix
@@ -17,8 +17,8 @@
   requests,
   setuptools-scm,
   xorgserver,
+  nixosTests,
 }:
-
 buildPythonPackage rec {
   pname = "qtile-extras";
   version = "0.33.0";
@@ -86,6 +86,8 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "qtile_extras" ];
 
+  passthru.tests.qtile-extras = nixosTests.qtile-extras;
+
   meta = with lib; {
     description = "Extra modules and widgets for the Qtile tiling window manager";
     homepage = "https://github.com/elParaguayo/qtile-extras";
