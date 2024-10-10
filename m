From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] colord: add enableSystemd option
Date: Thu, 10 Oct 2024 14:12:39 +0000
Message-ID: <347743.patch.70ed042b934a@nixpkgs.nixlore.dev>
In-Reply-To: <347743@nixpkgs.nixlore.dev>
References: <347743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347743/commits/70ed042b934a05b104f0cbaef6086da543618de8
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 7f2a6f17fccf ("xdg-desktop-portal-gtk: Enable all default
portals unconditionally"), building colord is necessary to build
xdg-desktop-portal-gtk, but it wasn't possible for systems that can't
use systemd.

I've called the option "enableSystemd" for consistency with the
existing "enableDaemon" option.

As usual in Nixpkgs, the user is responsible for also overriding udev
to a non-systemd implementation if necessary.
---
 pkgs/tools/misc/colord/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/tools/misc/colord/default.nix b/pkgs/tools/misc/colord/default.nix
index 986babbf2867..da893702d9d5 100644
--- a/pkgs/tools/misc/colord/default.nix
+++ b/pkgs/tools/misc/colord/default.nix
@@ -10,7 +10,9 @@
 , gusb
 , lcms2
 , sqlite
+, udev
 , systemd
+, enableSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd
 , dbus
 , gobject-introspection
 , argyllcms
@@ -60,6 +62,11 @@ stdenv.mkDerivation rec {
     "-Dvapi=true"
     "-Ddaemon=${lib.boolToString enableDaemon}"
     "-Ddaemon_user=colord"
+    (lib.mesonBool "systemd" enableSystemd)
+
+    # The presence of the "udev" pkg-config module (as opposed to "libudev")
+    # indicates whether rules are supported.
+    (lib.mesonBool "udev_rules" (lib.elem "udev" udev.meta.pkgConfigModules))
   ];
 
   nativeBuildInputs = [
@@ -90,6 +97,8 @@ stdenv.mkDerivation rec {
     libgudev
     sane-backends
     sqlite
+    udev
+  ] ++ lib.optionals enableSystemd [
     systemd
   ] ++ lib.optionals enableDaemon [
     polkit
