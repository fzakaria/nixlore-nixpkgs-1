From: "iamtimmy" <58427647+iamtimmy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oversteer: fix udev rule package paths
Date: Thu, 12 Dec 2024 21:49:39 +0000
Message-ID: <364728.patch.41135a0fd842@nixpkgs.nixlore.dev>
In-Reply-To: <364728@nixpkgs.nixlore.dev>
References: <364728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364728/commits/41135a0fd842f4adce8d68d28ffe7e30ae88e776
X-GitHub-Login: iamtimmy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the following in a nixosModule context
`services.udev.packages = with pkgs; [ oversteer ];`
A `nixos-rebuild` fails with `contains references to
/usr/bin/evdev-joystick`
---
 pkgs/by-name/ov/oversteer/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ov/oversteer/package.nix b/pkgs/by-name/ov/oversteer/package.nix
index fd1e063529ae..f172c3196292 100644
--- a/pkgs/by-name/ov/oversteer/package.nix
+++ b/pkgs/by-name/ov/oversteer/package.nix
@@ -16,7 +16,9 @@
   wrapGAppsHook3,
   gobject-introspection,
   bash,
+  linuxConsoleTools,
 }:
+
 let
   python = python3.withPackages (
     p: with p; [
@@ -86,7 +88,9 @@ stdenv.mkDerivation {
 
   postInstall = ''
     substituteInPlace $out/lib/udev/rules.d/* \
-      --replace /bin/sh ${bash}/bin/sh
+      --replace-fail /bin/sh ${bash}/bin/sh
+    substituteInPlace $out/lib/udev/rules.d/99-fanatec-wheel-perms.rules \
+      --replace-fail /usr/bin/evdev-joystick ${linuxConsoleTools}/bin/evdev-joystick
   '';
 
   patches = [ ];
