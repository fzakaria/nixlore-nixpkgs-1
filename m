From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtile: Fix QTile restart environment
Date: Fri, 31 May 2024 13:27:41 +0000
Message-ID: <299843.c2142166669@nixpkgs.nixlore.dev>
In-Reply-To: <299843@nixpkgs.nixlore.dev>
References: <299843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299843#issuecomment-2142166669
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am working on a patch on the qtile nixos vm test to check it, not yet working atm:

- move `qtile.nix` -> `qtile/default.nix`
- reflect `qtile.nix` -> `qtile/default.nix` in all-tests.nix

**nixos/tests/qtile.nix:**

- add the default config with a small patch featuring `qtile_extras`
- add a test running `pkiill -f qtile -SIGUSR2` to force qtile restart

**qtile/add-widget.patch:**

- a small patch file to add the analogue clock from `qtile-extras` in the bar:

```diff
--- qtile.nix	2024-05-31 14:58:12.676212784 +0200
+++ qtile/default.nix	2024-05-31 16:47:08.694610848 +0200
@@ -1,15 +1,46 @@
-import ./make-test-python.nix ({ lib, ...} : {
+import ../make-test-python.nix ({ lib, ...} : {
   name = "qtile";
 
   meta = {
     maintainers = with lib.maintainers; [ sigmanificient ];
   };
 
-  nodes.machine = { pkgs, lib, ... }: {
-    imports = [ ./common/x11.nix ./common/user-account.nix ];
+  nodes.machine = { pkgs, lib, ... }: let
+    qtile-config = pkgs.callPackage
+      ({ stdenvNoCC, fetchurl, tree }:
+      stdenvNoCC.mkDerivation {
+      name = "qtile-config";
+      version = "0.0.1";
+
+      src = fetchurl {
+        url = "https://raw.githubusercontent.com/qtile/qtile/master/libqtile/resources/default_config.py";
+        hash = "sha256-Y5W277CWVNSi4BdgEW/f7Px/MMjnN9W9TDqdOncVwPc=";
+      };
+
+      prePatch = ''
+        cp $src config.py
+      '';
+
+      patches = [ ./add-widget.patch ];
+
+      dontUnpack = true;
+      dontBuild = true;
+
+      installPhase = ''
+        mkdir -p $out
+        cp config.py $out/config.py
+      '';
+    }) {};
+  in {
+    imports = [ ../common/x11.nix ../common/user-account.nix ];
     test-support.displayManager.auto.user = "alice";
 
-    services.xserver.windowManager.qtile.enable = true;
+    services.xserver.windowManager.qtile = {
+      enable = true;
+      configFile = "${qtile-config}/config.py";
+      extraPackages = ps: [ ps.qtile-extras ];
+    };
+
     services.displayManager.defaultSession = lib.mkForce "none+qtile";
 
     environment.systemPackages = [ pkgs.kitty ];
@@ -30,5 +61,8 @@
         machine.wait_for_window(r"alice.*?machine")
         machine.sleep(2)
         machine.screenshot("terminal")
+
+    with subtest("ensure we can restart qtile properly"):
+        ...
   '';
 })

--- /dev/null	2024-05-29 08:25:18.003968520 +0200
+++ qtile/add-widget.patch	2024-05-31 14:55:47.225636465 +0200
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

--- all-tests.nix	2024-05-31 15:03:10.720117695 +0200
+++ all-tests.nix	2024-05-31 15:02:53.903519615 +0200
@@ -783,7 +783,7 @@
   qgis = handleTest ./qgis.nix { qgisPackage = pkgs.qgis; };
   qgis-ltr = handleTest ./qgis.nix { qgisPackage = pkgs.qgis-ltr; };
   qownnotes = handleTest ./qownnotes.nix {};
-  qtile = handleTest ./qtile.nix {};
+  qtile = handleTest ./qtile {};
   quake3 = handleTest ./quake3.nix {};
   quicktun = handleTest ./quicktun.nix {};
   quorum = handleTest ./quorum.nix {};
```
