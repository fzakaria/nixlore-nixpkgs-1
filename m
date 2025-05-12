From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/windowManager.*: remove with lib, add package option
Date: Mon, 12 May 2025 08:51:54 +0000
Message-ID: <406398.patch.d8d26b94ecb4@nixpkgs.nixlore.dev>
In-Reply-To: <406398@nixpkgs.nixlore.dev>
References: <406398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406398/commits/d8d26b94ecb4dd8603c75fd31d25048c24922e90
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |  2 ++
 .../services/x11/window-managers/2bwm.nix     | 15 ++++++-----
 .../services/x11/window-managers/berry.nix    | 15 ++++++-----
 .../services/x11/window-managers/cwm.nix      | 13 +++++-----
 .../services/x11/window-managers/e16.nix      | 15 ++++++-----
 .../services/x11/window-managers/evilwm.nix   | 15 ++++++-----
 .../services/x11/window-managers/fluxbox.nix  | 15 ++++++-----
 .../services/x11/window-managers/fvwm2.nix    | 20 ++++++---------
 .../services/x11/window-managers/fvwm3.nix    | 14 +++++------
 .../x11/window-managers/hackedbox.nix         | 15 ++++++-----
 .../services/x11/window-managers/hypr.nix     | 15 ++++++-----
 .../services/x11/window-managers/icewm.nix    | 15 ++++++-----
 .../services/x11/window-managers/jwm.nix      | 15 ++++++-----
 .../services/x11/window-managers/leftwm.nix   | 15 ++++++-----
 .../services/x11/window-managers/lwm.nix      | 15 ++++++-----
 .../services/x11/window-managers/metacity.nix | 11 ++++----
 .../services/x11/window-managers/mlvwm.nix    | 19 +++++++-------
 .../services/x11/window-managers/mwm.nix      | 15 ++++++-----
 .../services/x11/window-managers/notion.nix   | 13 +++++-----
 .../services/x11/window-managers/openbox.nix  | 14 +++++------
 .../services/x11/window-managers/pekwm.nix    | 15 ++++++-----
 .../x11/window-managers/ratpoison.nix         | 15 ++++++-----
 .../services/x11/window-managers/smallwm.nix  | 15 ++++++-----
 .../services/x11/window-managers/spectrwm.nix | 13 +++++-----
 .../services/x11/window-managers/tinywm.nix   | 15 ++++++-----
 .../services/x11/window-managers/twm.nix      | 25 ++++++-------------
 .../x11/window-managers/windowlab.nix         |  9 ++++---
 .../x11/window-managers/windowmaker.nix       | 15 ++++++-----
 .../x11/window-managers/wmderland.nix         | 24 +++++++++---------
 .../services/x11/window-managers/wmii.nix     | 16 ++++++------
 30 files changed, 204 insertions(+), 244 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 4e6cc85f96f7..21b6f195005e 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -281,6 +281,8 @@
 
 - [`virtualisation.qemu.firmware.enable`](#opt-virtualisation.qemu.firmware.enable) has been added to install QEMU firmware descriptors to {file}`/etc/qemu/firmware`, making the corresponding firmware images discoverable by tools such as `systemd-vmspawn`. By default this exposes the firmware bundled with QEMU. Further firmware can be added via [`virtualisation.qemu.firmware.packages`](#opt-virtualisation.qemu.firmware.packages), for example the new `OVMF-amdsev` and `OVMF-inteltdx` packages, which provide UEFI firmware for AMD SEV-SNP and Intel TDX confidential VMs.
 
+- All modules for standalone window managers now have a `package` option (i.e. [](#opt-services.xserver.windowManager.spectrwm.package), [](#opt-services.xserver.windowManager.leftwm.package), and so on). This allows modifying the WM packages directly instead of using an overlay.
+
 - `boot.loader.systemd-boot` gained support for [Automatic Boot Assessment](https://systemd.io/AUTOMATIC_BOOT_ASSESSMENT/) via the new [`boot.loader.systemd-boot.bootCounting`](#opt-boot.loader.systemd-boot.bootCounting.enable) options, allowing automatic detection of and recovery from bad NixOS generations. As part of this change, boot loader entries on the ESP/XBOOTLDR partition are now named `nixos-<content-hash>.conf` instead of `nixos-generation-<n>.conf`; existing entries are migrated automatically on the next `nixos-rebuild boot`/`switch`.
 
 - `services.nginx` gained a [`lua`](#opt-services.nginx.lua.enable) option to enable Lua scripting via OpenResty's lua-nginx-module on a stock nginx, configuring `lua_package_path`/`lua_package_cpath` from the packages listed in [`services.nginx.lua.extraPackages`](#opt-services.nginx.lua.extraPackages). Use this to add Lua to a regular nginx; for the full OpenResty platform (libraries that rely on its bundled lualib, such as `lua-resty-openidc`), set `services.nginx.package` to `pkgs.openresty` instead — the option configures the Lua search path for it too.
diff --git a/nixos/modules/services/x11/window-managers/2bwm.nix b/nixos/modules/services/x11/window-managers/2bwm.nix
index ce01fcb17a10..4273eaf4f34b 100644
--- a/nixos/modules/services/x11/window-managers/2bwm.nix
+++ b/nixos/modules/services/x11/window-managers/2bwm.nix
@@ -5,8 +5,6 @@
   ...
 }:
 
-with lib;
-
 let
 
   cfg = config.services.xserver.windowManager."2bwm";
@@ -17,23 +15,24 @@ in
 
   ###### interface
 
-  options = {
-    services.xserver.windowManager."2bwm".enable = mkEnableOption "2bwm";
+  options.services.xserver.windowManager."2bwm" = {
+    enable = lib.mkEnableOption "2bwm";
+    package = lib.mkPackageOption pkgs "_2bwm" { };
   };
 
   ###### implementation
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
 
-    services.xserver.windowManager.session = singleton {
+    services.xserver.windowManager.session = lib.singleton {
       name = "2bwm";
       start = ''
-        ${pkgs._2bwm}/bin/2bwm &
+        ${cfg.package}/bin/2bwm &
         waitPID=$!
       '';
     };
 
-    environment.systemPackages = [ pkgs._2bwm ];
+    environment.systemPackages = [ cfg.package ];
 
   };
 
diff --git a/nixos/modules/services/x11/window-managers/berry.nix b/nixos/modules/services/x11/window-managers/berry.nix
index ba094d0e3efc..0dd2e938c59c 100644
--- a/nixos/modules/services/x11/window-managers/berry.nix
+++ b/nixos/modules/services/x11/window-managers/berry.nix
@@ -5,26 +5,25 @@
   ...
 }:
 
-with lib;
-
 let
   cfg = config.services.xserver.windowManager.berry;
 in
 {
   ###### interface
-  options = {
-    services.xserver.windowManager.berry.enable = mkEnableOption "berry";
+  options.services.xserver.windowManager.berry = {
+    enable = lib.mkEnableOption "berry";
+    package = lib.mkPackageOption pkgs "berry" { };
   };
 
   ###### implementation
-  config = mkIf cfg.enable {
-    services.xserver.windowManager.session = singleton {
+  config = lib.mkIf cfg.enable {
+    services.xserver.windowManager.session = lib.singleton {
       name = "berry";
       start = ''
-        ${pkgs.berry}/bin/berry &
+        ${cfg.package}/bin/berry &
         waitPID=$!
       '';
     };
-    environment.systemPackages = [ pkgs.berry ];
+    environment.systemPackages = [ cfg.package ];
   };
 }
diff --git a/nixos/modules/services/x11/window-managers/cwm.nix b/nixos/modules/services/x11/window-managers/cwm.nix
index d2be487b0d4c..39fc86bf551d 100644
--- a/nixos/modules/services/x11/window-managers/cwm.nix
+++ b/nixos/modules/services/x11/window-managers/cwm.nix
@@ -5,23 +5,22 @@
   ...
 }:
 
-with lib;
-
 let
   cfg = config.services.xserver.windowManager.cwm;
 in
 {
-  options = {
-    services.xserver.windowManager.cwm.enable = mkEnableOption "cwm";
+  options.services.xserver.windowManager.cwm = {
+    enable = lib.mkEnableOption "cwm";
+    package = lib.mkPackageOption pkgs "cwm" { };
   };
-  config = mkIf cfg.enable {
-    services.xserver.windowManager.session = singleton {
+  config = lib.mkIf cfg.enable {
+    services.xserver.windowManager.session = lib.singleton {
       name = "cwm";
       start = ''
         cwm &
         waitPID=$!
       '';
     };
-    environment.systemPackages = [ pkgs.cwm ];
+    environment.systemPackages = [ cfg.package ];
   };
 }
diff --git a/nixos/modules/services/x11/window-managers/e16.nix b/nixos/modules/services/x11/window-managers/e16.nix
index b1ed3ea66417..642dbb665be5 100644
--- a/nixos/modules/services/x11/window-managers/e16.nix
+++ b/nixos/modules/services/x11/window-managers/e16.nix
@@ -5,27 +5,26 @@
   ...
 }:
 
-with lib;
-
 let
   cfg = config.services.xserver.windowManager.e16;
 in
 {
   ###### interface
-  options = {
-    services.xserver.windowManager.e16.enable = mkEnableOption "e16";
+  options.services.xserver.windowManager.e16 = {
+    enable = lib.mkEnableOption "e16";
+    package = lib.mkPackageOption pkgs "e16" { };
   };
 
   ###### implementation
-  config = mkIf cfg.enable {
-    services.xserver.windowManager.session = singleton {
+  config = lib.mkIf cfg.enable {
+    services.xserver.windowManager.session = lib.singleton {
       name = "E16";
       start = ''
-        ${pkgs.e16}/bin/e16 &
+        ${cfg.package}/bin/e16 &
         waitPID=$!
       '';
     };
 
-    environment.systemPackages = [ pkgs.e16 ];
+    environment.systemPackages = [ cfg.package ];
   };
 }
diff --git a/nixos/modules/services/x11/window-managers/evilwm.nix b/nixos/modules/services/x11/window-managers/evilwm.nix
index a89e97f358a6..45e6357644d3 100644
--- a/nixos/modules/services/x11/window-managers/evilwm.nix
+++ b/nixos/modules/services/x11/window-managers/evilwm.nix
@@ -5,26 +5,25 @@
   ...
 }:
 
-with lib;
-
 let
   cfg = config.services.xserver.windowManager.evilwm;
 in
 {
   ###### interface
-  options = {
-    services.xserver.windowManager.evilwm.enable = mkEnableOption "evilwm";
+  options.services.xserver.windowManager.evilwm = {
+    enable = lib.mkEnableOption "evilwm";
+    package = lib.mkPackageOption pkgs "evilwm" { };
   };
 
   ###### implementation
-  config = mkIf cfg.enable {
-    services.xserver.windowManager.session = singleton {
+  config = lib.mkIf cfg.enable {
+    services.xserver.windowManager.session = lib.singleton {
       name = "evilwm";
       start = ''
-        ${pkgs.evilwm}/bin/evilwm &
+        ${cfg.package}/bin/evilwm &
         waitPID=$!
       '';
     };
-    environment.systemPackages = [ pkgs.evilwm ];
+    environment.systemPackages = [ cfg.package ];
   };
 }
diff --git a/nixos/modules/services/x11/window-managers/fluxbox.nix b/nixos/modules/services/x11/window-managers/fluxbox.nix
index b97433d87306..1d6d94bb8884 100644
--- a/nixos/modules/services/x11/window-managers/fluxbox.nix
+++ b/nixos/modules/services/x11/window-managers/fluxbox.nix
@@ -5,26 +5,25 @@
   ...
 }:
 
-with lib;
-
 let
   cfg = config.services.xserver.windowManager.fluxbox;
 in
 {
   ###### interface
-  options = {
-    services.xserver.windowManager.fluxbox.enable = mkEnableOption "fluxbox";
+  options.services.xserver.windowManager.fluxbox = {
+    enable = lib.mkEnableOption "fluxbox";
+    package = lib.mkPackageOption pkgs "fluxbox" { };
   };
 
   ###### implementation
-  config = mkIf cfg.enable {
-    services.xserver.windowManager.session = singleton {
+  config = lib.mkIf cfg.enable {
+    services.xserver.windowManager.session = lib.singleton {
       name = "fluxbox";
       start = ''
-        ${pkgs.fluxbox}/bin/startfluxbox &
+        ${cfg.package}/bin/startfluxbox &
         waitPID=$!
       '';
     };
-    environment.systemPackages = [ pkgs.fluxbox ];
+    environment.systemPackages = [ cfg.package ];
   };
 }
diff --git a/nixos/modules/services/x11/window-managers/fvwm2.nix b/nixos/modules/services/x11/window-managers/fvwm2.nix
index 494008a280d0..b4bbd8b2cab9 100644
--- a/nixos/modules/services/x11/window-managers/fvwm2.nix
+++ b/nixos/modules/services/x11/window-managers/fvwm2.nix
@@ -5,17 +5,15 @@
   ...
 }:
 
-with lib;
-
 let
   cfg = config.services.xserver.windowManager.fvwm2;
-  fvwm2 = pkgs.fvwm2.override { enableGestures = cfg.gestures; };
+  fvwm2 = cfg.package.override { enableGestures = cfg.gestures; };
 in
 
 {
 
   imports = [
-    (mkRenamedOptionModule
+    (lib.mkRenamedOptionModule
       [ "services" "xserver" "windowManager" "fvwm" ]
       [ "services" "xserver" "windowManager" "fvwm2" ]
     )
@@ -25,20 +23,18 @@ in
 
   options = {
     services.xserver.windowManager.fvwm2 = {
-      enable = mkEnableOption "Fvwm2 window manager";
+      enable = lib.mkEnableOption "Fvwm2 window manager";
+
+      package = lib.mkPackageOption pkgs "fvwm2" { };
 
-      gestures = mkOption {
-        default = false;
-        type = types.bool;
-        description = "Whether or not to enable libstroke for gesture support";
-      };
+      gestures = lib.mkEnableOption "libstroke for gesture support";
     };
   };
 
   ###### implementation
 
-  config = mkIf cfg.enable {
-    services.xserver.windowManager.session = singleton {
+  config = lib.mkIf cfg.enable {
+    services.xserver.windowManager.session = lib.singleton {
       name = "fvwm2";
       start = ''
         ${fvwm2}/bin/fvwm &
diff --git a/nixos/modules/services/x11/window-managers/fvwm3.nix b/nixos/modules/services/x11/window-managers/fvwm3.nix
index 2335adb2f531..942080743d17 100644
--- a/nixos/modules/services/x11/window-managers/fvwm3.nix
+++ b/nixos/modules/services/x11/window-managers/fvwm3.nix
@@ -5,11 +5,8 @@
   ...
 }:
 
-with lib;
-
 let
   cfg = config.services.xserver.windowManager.fvwm3;
-  inherit (pkgs) fvwm3;
 in
 
 {
@@ -18,21 +15,22 @@ in
 
   options = {
     services.xserver.windowManager.fvwm3 = {
-      enable = mkEnableOption "Fvwm3 window manager";
+      enable = lib.mkEnableOption "Fvwm3 window manager";
+      package = lib.mkPackageOption pkgs "fvwm3" { };
     };
   };
 
   ###### implementation
 
-  config = mkIf cfg.enable {
-    services.xserver.windowManager.session = singleton {
+  config = lib.mkIf cfg.enable {
+    services.xserver.windowManager.session = lib.singleton {
       name = "fvwm3";
       start = ''
-        ${fvwm3}/bin/fvwm3 &
+        ${cfg.package}/bin/fvwm3 &
         waitPID=$!
       '';
     };
 
-    environment.systemPackages = [ fvwm3 ];
+    environment.systemPackages = [ cfg.package ];
   };
 }
diff --git a/nixos/modules/services/x11/window-managers/hackedbox.nix b/nixos/modules/services/x11/window-managers/hackedbox.nix
index b13f1489b2ed..cdec5294cb1e 100644
--- a/nixos/modules/services/x11/window-managers/hackedbox.nix
+++ b/nixos/modules/services/x11/window-managers/hackedbox.nix
@@ -5,26 +5,25 @@
   ...
 }:
 
-with lib;
-
 let
   cfg = config.services.xserver.windowManager.hackedbox;
 in
 {
   ###### interface
-  options = {
-    services.xserver.windowManager.hackedbox.enable = mkEnableOption "hackedbox";
+  options.services.xserver.windowManager.hackedbox = {
+    enable = lib.mkEnableOption "hackedbox";
+    package = lib.mkPackageOption pkgs "hackedbox" { };
   };
 
   ###### implementation
-  config = mkIf cfg.enable {
-    services.xserver.windowManager.session = singleton {
+  config = lib.mkIf cfg.enable {
+    services.xserver.windowManager.session = lib.singleton {
       name = "hackedbox";
       start = ''
-        ${pkgs.hackedbox}/bin/hackedbox &
+        ${cfg.package}/bin/hackedbox &
         waitPID=$!
       '';
     };
-    environment.systemPackages = [ pkgs.hackedbox ];
+    environment.systemPackages = [ cfg.package ];
   };
 }
diff --git a/nixos/modules/services/x11/window-managers/hypr.nix b/nixos/modules/services/x11/window-managers/hypr.nix
index 8763f505d56e..1c907d9a3571 100644
--- a/nixos/modules/services/x11/window-managers/hypr.nix
+++ b/nixos/modules/services/x11/window-managers/hypr.nix
@@ -5,26 +5,25 @@
   ...
 }:
 
-with lib;
-
 let
   cfg = config.services.xserver.windowManager.hypr;
 in
 {
   ###### interface
-  options = {
-    services.xserver.windowManager.hypr.enable = mkEnableOption "hypr";
+  options.services.xserver.windowManager.hypr = {
+    enable = lib.mkEnableOption "hypr";
+    package = lib.mkPackageOption pkgs "hypr" { };
   };
 
   ###### implementation
-  config = mkIf cfg.enable {
-    services.xserver.windowManager.session = singleton {
+  config = lib.mkIf cfg.enable {
+    services.xserver.windowManager.session = lib.singleton {
       name = "hypr";
       start = ''
-        ${pkgs.hypr}/bin/Hypr &
+        ${cfg.package}/bin/Hypr &
         waitPID=$!
       '';
     };
-    environment.systemPackages = [ pkgs.hypr ];
+    environment.systemPackages = [ cfg.package ];
   };
 }
diff --git a/nixos/modules/services/x11/window-managers/icewm.nix b/nixos/modules/services/x11/window-managers/icewm.nix
index 9bb34d248152..12975da05766 100644
--- a/nixos/modules/services/x11/window-managers/icewm.nix
+++ b/nixos/modules/services/x11/window-managers/icewm.nix
@@ -5,27 +5,26 @@
   ...
 }:
 
-with lib;
-
 let
   cfg = config.services.xserver.windowManager.icewm;
 in
 {
   ###### interface
-  options = {
-    services.xserver.windowManager.icewm.enable = mkEnableOption "icewm";
+  options.services.xserver.windowManager.icewm = {
+    enable = lib.mkEnableOption "icewm";
+    package = lib.mkPackageOption pkgs "icewm" { };
   };
 
   ###### implementation
-  config = mkIf cfg.enable {
-    services.xserver.windowManager.session = singleton {
+  config = lib.mkIf cfg.enable {
+    services.xserver.windowManager.session = lib.singleton {
       name = "icewm";
       start = ''
-        ${pkgs.icewm}/bin/icewm-session &
+        ${cfg.package}/bin/icewm-session &
         waitPID=$!
       '';
     };
 
-    environment.systemPackages = [ pkgs.icewm ];
+    environment.systemPackages = [ cfg.package ];
   };
 }
diff --git a/nixos/modules/services/x11/window-managers/jwm.nix b/nixos/modules/services/x11/window-managers/jwm.nix
index bf86d184ae22..9b51bc25c4c8 100644
--- a/nixos/modules/services/x11/window-managers/jwm.nix
+++ b/nixos/modules/services/x11/window-managers/jwm.nix
@@ -5,26 +5,25 @@
   ...
 }:
 
-with lib;
-
 let
   cfg = config.services.xserver.windowManager.jwm;
 in
 {
   ###### interface
-  options = {
-    services.xserver.windowManager.jwm.enable = mkEnableOption "jwm";
+  options.services.xserver.windowManager.jwm = {
+    enable = lib.mkEnableOption "jwm";
+    package = lib.mkPackageOption pkgs "jwm" { };
   };
 
   ###### implementation
-  config = mkIf cfg.enable {
-    services.xserver.windowManager.session = singleton {
+  config = lib.mkIf cfg.enable {
+    services.xserver.windowManager.session = lib.singleton {
       name = "jwm";
       start = ''
-        ${pkgs.jwm}/bin/jwm &
+        ${cfg.package}/bin/jwm &
         waitPID=$!
       '';
     };
-    environment.systemPackages = [ pkgs.jwm ];
+    environment.systemPackages = [ cfg.package ];
   };
 }
diff --git a/nixos/modules/services/x11/window-managers/leftwm.nix b/nixos/modules/services/x11/window-managers/leftwm.nix
index c58e3ef89ae2..6ff81ad04108 100644
--- a/nixos/modules/services/x11/window-managers/leftwm.nix
+++ b/nixos/modules/services/x11/window-managers/leftwm.nix
@@ -5,26 +5,25 @@
   ...
 }:
 
-with lib;
-
 let
   cfg = config.services.xserver.windowManager.leftwm;
 in
 {
   ###### interface
-  options = {
-    services.xserver.windowManager.leftwm.enable = mkEnableOption "leftwm";
+  options.services.xserver.windowManager.leftwm = {
+    enable = lib.mkEnableOption "leftwm";
+    package = lib.mkPackageOption pkgs "leftwm" { };
   };
 
   ###### implementation
-  config = mkIf cfg.enable {
-    services.xserver.windowManager.session = singleton {
+  config = lib.mkIf cfg.enable {
+    services.xserver.windowManager.session = lib.singleton {
       name = "leftwm";
       start = ''
-        ${pkgs.leftwm}/bin/leftwm &
+        ${cfg.package}/bin/leftwm &
         waitPID=$!
       '';
     };
-    environment.systemPackages = [ pkgs.leftwm ];
+    environment.systemPackages = [ cfg.package ];
   };
 }
diff --git a/nixos/modules/services/x11/window-managers/lwm.nix b/nixos/modules/services/x11/window-managers/lwm.nix
index b1d5e80e3f9d..bd672ce81b34 100644
--- a/nixos/modules/services/x11/window-managers/lwm.nix
+++ b/nixos/modules/services/x11/window-managers/lwm.nix
@@ -5,26 +5,25 @@
   ...
 }:
 
-with lib;
-
 let
   cfg = config.services.xserver.windowManager.lwm;
 in
 {
   ###### interface
-  options = {
-    services.xserver.windowManager.lwm.enable = mkEnableOption "lwm";
+  options.services.xserver.windowManager.lwm = {
+    enable = lib.mkEnableOption "lwm";
+    package = lib.mkPackageOption pkgs "lwm" { };
   };
 
   ###### implementation
-  config = mkIf cfg.enable {
-    services.xserver.windowManager.session = singleton {
+  config = lib.mkIf cfg.enable {
+    services.xserver.windowManager.session = lib.singleton {
       name = "lwm";
       start = ''
-        ${pkgs.lwm}/bin/lwm &
+        ${cfg.package}/bin/lwm &
         waitPID=$!
       '';
     };
-    environment.systemPackages = [ pkgs.lwm ];
+    environment.systemPackages = [ cfg.package ];
   };
 }
diff --git a/nixos/modules/services/x11/window-managers/metacity.nix b/nixos/modules/services/x11/window-managers/metacity.nix
index 7d9e21309612..dc9be3085111 100644
--- a/nixos/modules/services/x11/window-managers/metacity.nix
+++ b/nixos/modules/services/x11/window-managers/metacity.nix
@@ -6,14 +6,13 @@
 }:
 
 let
-
   cfg = config.services.xserver.windowManager.metacity;
-  inherit (pkgs) metacity;
 in
 
 {
-  options = {
-    services.xserver.windowManager.metacity.enable = lib.mkEnableOption "metacity";
+  options.services.xserver.windowManager.metacity = {
+    enable = lib.mkEnableOption "metacity";
+    package = lib.mkPackageOption pkgs "metacity" { };
   };
 
   config = lib.mkIf cfg.enable {
@@ -21,12 +20,12 @@ in
     services.xserver.windowManager.session = lib.singleton {
       name = "metacity";
       start = ''
-        ${metacity}/bin/metacity &
+        ${cfg.package}/bin/metacity &
         waitPID=$!
       '';
     };
 
-    environment.systemPackages = [ metacity ];
+    environment.systemPackages = [ cfg.package ];
 
   };
 
diff --git a/nixos/modules/services/x11/window-managers/mlvwm.nix b/nixos/modules/services/x11/window-managers/mlvwm.nix
index 5d25478a830a..19f4d4c04621 100644
--- a/nixos/modules/services/x11/window-managers/mlvwm.nix
+++ b/nixos/modules/services/x11/window-managers/mlvwm.nix
@@ -5,20 +5,19 @@
   ...
 }:
 
-with lib;
-
 let
   cfg = config.services.xserver.windowManager.mlvwm;
-
 in
 {
 
   options.services.xserver.windowManager.mlvwm = {
-    enable = mkEnableOption "Macintosh-like Virtual Window Manager";
+    enable = lib.mkEnableOption "Macintosh-like Virtual Window Manager";
+
+    package = lib.mkPackageOption pkgs "mlvwm" { };
 
-    configFile = mkOption {
+    configFile = lib.mkOption {
       default = null;
-      type = with types; nullOr path;
+      type = with lib.types; nullOr path;
       description = ''
         Path to the mlvwm configuration file.
         If left at the default value, $HOME/.mlvwmrc will be used.
@@ -26,22 +25,22 @@ in
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
 
     services.xserver.windowManager.session = [
       {
         name = "mlvwm";
         start = ''
-          ${pkgs.mlvwm}/bin/mlvwm ${optionalString (cfg.configFile != null) "-f /etc/mlvwm/mlvwmrc"} &
+          ${cfg.package}/bin/mlvwm ${lib.optionalString (cfg.configFile != null) "-f /etc/mlvwm/mlvwmrc"} &
           waitPID=$!
         '';
       }
     ];
 
-    environment.etc."mlvwm/mlvwmrc" = mkIf (cfg.configFile != null) {
+    environment.etc."mlvwm/mlvwmrc" = lib.mkIf (cfg.configFile != null) {
       source = cfg.configFile;
     };
 
-    environment.systemPackages = [ pkgs.mlvwm ];
+    environment.systemPackages = [ cfg.package ];
   };
 }
diff --git a/nixos/modules/services/x11/window-managers/mwm.nix b/nixos/modules/services/x11/window-managers/mwm.nix
index 6f10e07343cf..042270936017 100644
--- a/nixos/modules/services/x11/window-managers/mwm.nix
+++ b/nixos/modules/services/x11/window-managers/mwm.nix
@@ -5,26 +5,25 @@
   ...
 }:
 
-with lib;
-
 let
   cfg = config.services.xserver.windowManager.mwm;
 in
 {
   ###### interface
-  options = {
-    services.xserver.windowManager.mwm.enable = mkEnableOption "mwm";
+  options.services.xserver.windowManager.mwm = {
+    enable = lib.mkEnableOption "mwm";
+    package = lib.mkPackageOption pkgs "motif" { };
   };
 
   ###### implementation
-  config = mkIf cfg.enable {
-    services.xserver.windowManager.session = singleton {
+  config = lib.mkIf cfg.enable {
+    services.xserver.windowManager.session = lib.singleton {
       name = "mwm";
       start = ''
-        ${pkgs.motif}/bin/mwm &
+        ${cfg.package}/bin/mwm &
         waitPID=$!
       '';
     };
-    environment.systemPackages = [ pkgs.motif ];
+    environment.systemPackages = [ cfg.package ];
   };
 }
diff --git a/nixos/modules/services/x11/window-managers/notion.nix b/nixos/modules/services/x11/window-managers/notion.nix
index 797554eacde9..ebc074fd66e7 100644
--- a/nixos/modules/services/x11/window-managers/notion.nix
+++ b/nixos/modules/services/x11/window-managers/notion.nix
@@ -5,29 +5,28 @@
   ...
 }:
 
-with lib;
-
 let
   cfg = config.services.xserver.windowManager.notion;
 in
 
 {
-  options = {
-    services.xserver.windowManager.notion.enable = mkEnableOption "notion";
+  options.services.xserver.windowManager.notion = {
+    enable = lib.mkEnableOption "notion";
+    package = lib.mkPackageOption pkgs "notion" { };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     services.xserver.windowManager = {
       session = [
         {
           name = "notion";
           start = ''
-            ${pkgs.notion}/bin/notion &
+            ${cfg.package}/bin/notion &
             waitPID=$!
           '';
         }
       ];
     };
-    environment.systemPackages = [ pkgs.notion ];
+    environment.systemPackages = [ cfg.package ];
   };
 }
diff --git a/nixos/modules/services/x11/window-managers/openbox.nix b/nixos/modules/services/x11/window-managers/openbox.nix
index 5a9a45ca221e..e900bd9f5885 100644
--- a/nixos/modules/services/x11/window-managers/openbox.nix
+++ b/nixos/modules/services/x11/window-managers/openbox.nix
@@ -5,27 +5,25 @@
   ...
 }:
 
-with lib;
 let
   cfg = config.services.xserver.windowManager.openbox;
 in
 
 {
-  options = {
-    services.xserver.windowManager.openbox.enable = mkEnableOption "openbox";
+  options.services.xserver.windowManager.openbox = {
+    enable = lib.mkEnableOption "openbox";
+    package = lib.mkPackageOption pkgs "openbox" { };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     services.xserver.windowManager = {
       session = [
         {
           name = "openbox";
-          start = "
-          ${pkgs.openbox}/bin/openbox-session
-        ";
+          start = "${cfg.package}/bin/openbox-session";
         }
       ];
     };
-    environment.systemPackages = [ pkgs.openbox ];
+    environment.systemPackages = [ cfg.package ];
   };
 }
diff --git a/nixos/modules/services/x11/window-managers/pekwm.nix b/nixos/modules/services/x11/window-managers/pekwm.nix
index e4881d676cb6..28c0081f9101 100644
--- a/nixos/modules/services/x11/window-managers/pekwm.nix
+++ b/nixos/modules/services/x11/window-managers/pekwm.nix
@@ -5,26 +5,25 @@
   ...
 }:
 
-with lib;
-
 let
   cfg = config.services.xserver.windowManager.pekwm;
 in
 {
   ###### interface
-  options = {
-    services.xserver.windowManager.pekwm.enable = mkEnableOption "pekwm";
+  options.services.xserver.windowManager.pekwm = {
+    enable = lib.mkEnableOption "pekwm";
+    package = lib.mkPackageOption pkgs "pekwm" { };
   };
 
   ###### implementation
-  config = mkIf cfg.enable {
-    services.xserver.windowManager.session = singleton {
+  config = lib.mkIf cfg.enable {
+    services.xserver.windowManager.session = lib.singleton {
       name = "pekwm";
       start = ''
-        ${pkgs.pekwm}/bin/pekwm &
+        ${cfg.package}/bin/pekwm &
         waitPID=$!
       '';
     };
-    environment.systemPackages = [ pkgs.pekwm ];
+    environment.systemPackages = [ cfg.package ];
   };
 }
diff --git a/nixos/modules/services/x11/window-managers/ratpoison.nix b/nixos/modules/services/x11/window-managers/ratpoison.nix
index 44413c1adc3a..665e92a47a28 100644
--- a/nixos/modules/services/x11/window-managers/ratpoison.nix
+++ b/nixos/modules/services/x11/window-managers/ratpoison.nix
@@ -5,26 +5,25 @@
   ...
 }:
 
-with lib;
-
 let
   cfg = config.services.xserver.windowManager.ratpoison;
 in
 {
   ###### interface
-  options = {
-    services.xserver.windowManager.ratpoison.enable = mkEnableOption "ratpoison";
+  options.services.xserver.windowManager.ratpoison = {
+    enable = lib.mkEnableOption "ratpoison";
+    package = lib.mkPackageOption pkgs "ratpoison" { };
   };
 
   ###### implementation
-  config = mkIf cfg.enable {
-    services.xserver.windowManager.session = singleton {
+  config = lib.mkIf cfg.enable {
+    services.xserver.windowManager.session = lib.singleton {
       name = "ratpoison";
       start = ''
-        ${pkgs.ratpoison}/bin/ratpoison &
+        ${cfg.package}/bin/ratpoison &
         waitPID=$!
       '';
     };
-    environment.systemPackages = [ pkgs.ratpoison ];
+    environment.systemPackages = [ cfg.package ];
   };
 }
diff --git a/nixos/modules/services/x11/window-managers/smallwm.nix b/nixos/modules/services/x11/window-managers/smallwm.nix
index e85b1a7bf2e0..a7f43cdd18bf 100644
--- a/nixos/modules/services/x11/window-managers/smallwm.nix
+++ b/nixos/modules/services/x11/window-managers/smallwm.nix
@@ -5,26 +5,25 @@
   ...
 }:
 
-with lib;
-
 let
   cfg = config.services.xserver.windowManager.smallwm;
 in
 {
   ###### interface
-  options = {
-    services.xserver.windowManager.smallwm.enable = mkEnableOption "smallwm";
+  options.services.xserver.windowManager.smallwm = {
+    enable = lib.mkEnableOption "smallwm";
+    package = lib.mkPackageOption pkgs "smallwm" { };
   };
 
   ###### implementation
-  config = mkIf cfg.enable {
-    services.xserver.windowManager.session = singleton {
+  config = lib.mkIf cfg.enable {
+    services.xserver.windowManager.session = lib.singleton {
       name = "smallwm";
       start = ''
-        ${pkgs.smallwm}/bin/smallwm &
+        ${cfg.package}/bin/smallwm &
         waitPID=$!
       '';
     };
-    environment.systemPackages = [ pkgs.smallwm ];
+    environment.systemPackages = [ cfg.package ];
   };
 }
diff --git a/nixos/modules/services/x11/window-managers/spectrwm.nix b/nixos/modules/services/x11/window-managers/spectrwm.nix
index 4a4b6920fdb1..fb7e44d2f802 100644
--- a/nixos/modules/services/x11/window-managers/spectrwm.nix
+++ b/nixos/modules/services/x11/window-managers/spectrwm.nix
@@ -5,29 +5,28 @@
   ...
 }:
 
-with lib;
-
 let
   cfg = config.services.xserver.windowManager.spectrwm;
 in
 
 {
-  options = {
-    services.xserver.windowManager.spectrwm.enable = mkEnableOption "spectrwm";
+  options.services.xserver.windowManager.spectrwm = {
+    enable = lib.mkEnableOption "spectrwm";
+    package = lib.mkPackageOption pkgs "spectrwm" { };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     services.xserver.windowManager = {
       session = [
         {
           name = "spectrwm";
           start = ''
-            ${pkgs.spectrwm}/bin/spectrwm &
+            ${cfg.package}/bin/spectrwm &
             waitPID=$!
           '';
         }
       ];
     };
-    environment.systemPackages = [ pkgs.spectrwm ];
+    environment.systemPackages = [ cfg.package ];
   };
 }
diff --git a/nixos/modules/services/x11/window-managers/tinywm.nix b/nixos/modules/services/x11/window-managers/tinywm.nix
index 9508f5757f44..aea68a8f62b4 100644
--- a/nixos/modules/services/x11/window-managers/tinywm.nix
+++ b/nixos/modules/services/x11/window-managers/tinywm.nix
@@ -5,26 +5,25 @@
   ...
 }:
 
-with lib;
-
 let
   cfg = config.services.xserver.windowManager.tinywm;
 in
 {
   ###### interface
-  options = {
-    services.xserver.windowManager.tinywm.enable = mkEnableOption "tinywm";
+  options.services.xserver.windowManager.tinywm = {
+    enable = lib.mkEnableOption "tinywm";
+    package = lib.mkPackageOption pkgs "tinywm" { };
   };
 
   ###### implementation
-  config = mkIf cfg.enable {
-    services.xserver.windowManager.session = singleton {
+  config = lib.mkIf cfg.enable {
+    services.xserver.windowManager.session = lib.singleton {
       name = "tinywm";
       start = ''
-        ${pkgs.tinywm}/bin/tinywm &
+        ${cfg.package}/bin/tinywm &
         waitPID=$!
       '';
     };
-    environment.systemPackages = [ pkgs.tinywm ];
+    environment.systemPackages = [ cfg.package ];
   };
 }
diff --git a/nixos/modules/services/x11/window-managers/twm.nix b/nixos/modules/services/x11/window-managers/twm.nix
index 2a640457e8f6..b3264b9b77c5 100644
--- a/nixos/modules/services/x11/window-managers/twm.nix
+++ b/nixos/modules/services/x11/window-managers/twm.nix
@@ -4,37 +4,26 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
-
   cfg = config.services.xserver.windowManager.twm;
-
 in
-
 {
-
   ###### interface
-
-  options = {
-    services.xserver.windowManager.twm.enable = mkEnableOption "twm";
+  options.services.xserver.windowManager.twm = {
+    enable = lib.mkEnableOption "twm";
+    package = lib.mkPackageOption pkgs "tab-window-manager" { };
   };
 
   ###### implementation
-
-  config = mkIf cfg.enable {
-
-    services.xserver.windowManager.session = singleton {
+  config = lib.mkIf cfg.enable {
+    services.xserver.windowManager.session = lib.singleton {
       name = "twm";
       start = ''
-        ${pkgs.tab-window-manager}/bin/twm &
+        ${lib.getExe cfg.package} &
         waitPID=$!
       '';
     };
 
-    environment.systemPackages = [ pkgs.tab-window-manager ];
-
+    environment.systemPackages = [ cfg.package ];
   };
-
 }
diff --git a/nixos/modules/services/x11/window-managers/windowlab.nix b/nixos/modules/services/x11/window-managers/windowlab.nix
index f71bb97cf056..943c896d004f 100644
--- a/nixos/modules/services/x11/window-managers/windowlab.nix
+++ b/nixos/modules/services/x11/window-managers/windowlab.nix
@@ -10,8 +10,9 @@ let
 in
 
 {
-  options = {
-    services.xserver.windowManager.windowlab.enable = lib.mkEnableOption "windowlab";
+  options.services.xserver.windowManager.windowlab = {
+    enable = lib.mkEnableOption "windowlab";
+    package = lib.mkPackageOption pkgs "windowlab" { };
   };
 
   config = lib.mkIf cfg.enable {
@@ -19,10 +20,10 @@ in
       session = [
         {
           name = "windowlab";
-          start = "${pkgs.windowlab}/bin/windowlab";
+          start = "${cfg.package}/bin/windowlab";
         }
       ];
     };
-    environment.systemPackages = [ pkgs.windowlab ];
+    environment.systemPackages = [ cfg.package ];
   };
 }
diff --git a/nixos/modules/services/x11/window-managers/windowmaker.nix b/nixos/modules/services/x11/window-managers/windowmaker.nix
index f5958d1f2a3e..6d2fb4f8ac9a 100644
--- a/nixos/modules/services/x11/window-managers/windowmaker.nix
+++ b/nixos/modules/services/x11/window-managers/windowmaker.nix
@@ -5,26 +5,25 @@
   ...
 }:
 
-with lib;
-
 let
   cfg = config.services.xserver.windowManager.windowmaker;
 in
 {
   ###### interface
-  options = {
-    services.xserver.windowManager.windowmaker.enable = mkEnableOption "windowmaker";
+  options.services.xserver.windowManager.windowmaker = {
+    enable = lib.mkEnableOption "windowmaker";
+    package = lib.mkPackageOption pkgs "windowmaker" { };
   };
 
   ###### implementation
-  config = mkIf cfg.enable {
-    services.xserver.windowManager.session = singleton {
+  config = lib.mkIf cfg.enable {
+    services.xserver.windowManager.session = lib.singleton {
       name = "windowmaker";
       start = ''
-        ${pkgs.windowmaker}/bin/wmaker &
+        ${cfg.package}/bin/wmaker &
         waitPID=$!
       '';
     };
-    environment.systemPackages = [ pkgs.windowmaker ];
+    environment.systemPackages = [ cfg.package ];
   };
 }
diff --git a/nixos/modules/services/x11/window-managers/wmderland.nix b/nixos/modules/services/x11/window-managers/wmderland.nix
index 96f3a8e34dff..433b566ebee4 100644
--- a/nixos/modules/services/x11/window-managers/wmderland.nix
+++ b/nixos/modules/services/x11/window-managers/wmderland.nix
@@ -5,26 +5,26 @@
   ...
 }:
 
-with lib;
-
 let
   cfg = config.services.xserver.windowManager.wmderland;
 in
 
 {
   options.services.xserver.windowManager.wmderland = {
-    enable = mkEnableOption "wmderland";
+    enable = lib.mkEnableOption "wmderland";
+
+    package = lib.mkPackageOption pkgs "wmderland" { };
 
-    extraSessionCommands = mkOption {
+    extraSessionCommands = lib.mkOption {
       default = "";
-      type = types.lines;
+      type = lib.types.lines;
       description = ''
         Shell commands executed just before wmderland is started.
       '';
     };
 
-    extraPackages = mkOption {
-      type = with types; listOf package;
+    extraPackages = lib.mkOption {
+      type = with lib.types; listOf package;
       default = with pkgs; [
         rofi
         dunst
@@ -33,7 +33,7 @@ in
         feh
         rxvt-unicode
       ];
-      defaultText = literalExpression ''
+      defaultText = lib.literalExpression ''
         with pkgs; [
           rofi
           dunst
@@ -49,18 +49,18 @@ in
     };
   };
 
-  config = mkIf cfg.enable {
-    services.xserver.windowManager.session = singleton {
+  config = lib.mkIf cfg.enable {
+    services.xserver.windowManager.session = lib.singleton {
       name = "wmderland";
       start = ''
         ${cfg.extraSessionCommands}
 
-        ${pkgs.wmderland}/bin/wmderland &
+        ${cfg.package}/bin/wmderland &
         waitPID=$!
       '';
     };
     environment.systemPackages = [
-      pkgs.wmderland
+      cfg.package
       pkgs.wmderlandc
     ]
     ++ cfg.extraPackages;
diff --git a/nixos/modules/services/x11/window-managers/wmii.nix b/nixos/modules/services/x11/window-managers/wmii.nix
index 8ca65f0e6543..9ab420dccaad 100644
--- a/nixos/modules/services/x11/window-managers/wmii.nix
+++ b/nixos/modules/services/x11/window-managers/wmii.nix
@@ -4,20 +4,18 @@
   pkgs,
   ...
 }:
-
-with lib;
 let
   cfg = config.services.xserver.windowManager.wmii;
-  wmii = pkgs.wmii;
 in
 {
-  options = {
-    services.xserver.windowManager.wmii.enable = mkEnableOption "wmii";
+  options.services.xserver.windowManager.wmii = {
+    enable = lib.mkEnableOption "wmii";
+    package = lib.mkPackageOption pkgs "wmii" { };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     services.xserver.windowManager.session =
-      singleton
+      lib.singleton
         # stop wmii by
         #   $wmiir xwrite /ctl quit
         # this will cause wmii exiting with exit code 0
@@ -36,11 +34,11 @@ in
           name = "wmii";
           start = ''
             while :; do
-              ${wmii}/bin/wmii && break
+              ${cfg.package}/bin/wmii && break
             done
           '';
         };
 
-    environment.systemPackages = [ wmii ];
+    environment.systemPackages = [ cfg.package ];
   };
 }
