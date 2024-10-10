From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xdg-desktop-portal-gtk: stop depending on gnome-settings-daemon at runtime
Date: Thu, 10 Oct 2024 13:48:43 +0000
Message-ID: <347739.patch.31131db0670a@nixpkgs.nixlore.dev>
In-Reply-To: <347739@nixpkgs.nixlore.dev>
References: <347739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347739/commits/31131db0670a0bbfea92fe2ee54ece2758e9e91e
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my Plasma 6 desktop this removed those dependencies:
colord: 1.4.6 → ∅, -3742.9 KiB
gcr: 4.3.1 → ∅, -2077.1 KiB
geocode-glib: 3.26.4 → ∅, -218.7 KiB
gnome-session-ctl: 47.0.1 → ∅, -37.6 KiB
gnome-settings-daemon: 47.2 → 47.2-gsettings, -6814.5 KiB
libgnomekbd: 3.28.1 → ∅, -689.5 KiB
libgweather: 4.4.4 → ∅, -23408.9 KiB
libxklavier: 5.4 → ∅, -158.8 KiB
---
 pkgs/by-name/xd/xdg-desktop-portal-gtk/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/xd/xdg-desktop-portal-gtk/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-gtk/package.nix
index 2cc28e37711d..647b916c0fe4 100644
--- a/pkgs/by-name/xd/xdg-desktop-portal-gtk/package.nix
+++ b/pkgs/by-name/xd/xdg-desktop-portal-gtk/package.nix
@@ -12,6 +12,7 @@
   glib,
   wrapGAppsHook3,
   gsettings-desktop-schemas,
+  runCommand,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -38,7 +39,11 @@ stdenv.mkDerivation (finalAttrs: {
     xdg-desktop-portal
     gsettings-desktop-schemas # settings exposed by settings portal
     gnome-desktop
-    gnome-settings-daemon # schemas needed for settings api (mostly useless now that fonts were moved to g-d-s, just mouse and xsettings)
+    # schemas needed for settings api (mostly useless now that fonts were moved to g-d-s, just mouse and xsettings)
+    (runCommand "gnome-settings-daemon-${gnome-settings-daemon.version}-gsettings-schemas" { } ''
+      mkdir -p $out/share
+      cp -r ${gnome-settings-daemon}/share/gsettings-schemas/ $out/share/
+    '')
   ];
 
   meta = with lib; {
