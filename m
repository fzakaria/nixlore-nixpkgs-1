From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] nixos/environment.noXlibs: remove `with lib;`
Date: Sun, 18 Aug 2024 13:15:26 +0000
Message-ID: <335603.patch.87c8da00faf6@nixpkgs.nixlore.dev>
In-Reply-To: <335603@nixpkgs.nixlore.dev>
References: <335603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335603/commits/87c8da00faf61e1751545eb98fd48c249f92820b
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/no-x-libs.nix | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/config/no-x-libs.nix b/nixos/modules/config/no-x-libs.nix
index 2448d08a2399..e3fd0b34ddf4 100644
--- a/nixos/modules/config/no-x-libs.nix
+++ b/nixos/modules/config/no-x-libs.nix
@@ -1,14 +1,10 @@
 # This module gets rid of all dependencies on X11 client libraries
 # (including fontconfig).
-
 { config, lib, ... }:
-
-with lib;
-
 {
   options = {
-    environment.noXlibs = mkOption {
-      type = types.bool;
+    environment.noXlibs = lib.mkOption {
+      type = lib.types.bool;
       default = false;
       description = ''
         Switch off the options in the default configuration that
@@ -20,13 +16,13 @@ with lib;
     };
   };
 
-  config = mkIf config.environment.noXlibs {
+  config = lib.mkIf config.environment.noXlibs {
     programs.ssh.setXAuthLocation = false;
     security.pam.services.su.forwardXAuth = lib.mkForce false;
 
     fonts.fontconfig.enable = false;
 
-    nixpkgs.overlays = singleton (const (super: {
+    nixpkgs.overlays = lib.singleton (lib.const (super: {
       beam = super.beam_nox;
       cairo = super.cairo.override { x11Support = false; };
       dbus = super.dbus.override { x11Support = false; };
@@ -81,7 +77,7 @@ with lib;
       ];
       qemu = super.qemu.override { gtkSupport = false; spiceSupport = false; sdlSupport = false; };
       qrencode = super.qrencode.overrideAttrs (_: { doCheck = false; });
-      qt5 = super.qt5.overrideScope (const (super': {
+      qt5 = super.qt5.overrideScope (lib.const (super': {
         qtbase = super'.qtbase.override { withGtk3 = false; withQttranslation = false; };
       }));
       stoken = super.stoken.override { withGTK3 = false; };
