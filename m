From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] mate.mate-gsettings-overrides: fix cross build
Date: Mon, 20 Jan 2025 13:21:02 +0000
Message-ID: <375316.patch.d8df002b9d51@nixpkgs.nixlore.dev>
In-Reply-To: <375316@nixpkgs.nixlore.dev>
References: <375316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375316/commits/d8df002b9d51f49d42795300bb2ebb5ca4440c06
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/mate/mate-gsettings-overrides/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/desktops/mate/mate-gsettings-overrides/default.nix b/pkgs/desktops/mate/mate-gsettings-overrides/default.nix
index 1945bf53103d..58e2d7a2071e 100644
--- a/pkgs/desktops/mate/mate-gsettings-overrides/default.nix
+++ b/pkgs/desktops/mate/mate-gsettings-overrides/default.nix
@@ -3,6 +3,7 @@
   runCommand,
   gsettings-desktop-schemas,
   mate-wayland-session,
+  buildPackages,
   glib,
 }:
 
@@ -24,5 +25,5 @@ runCommand "mate-gsettings-overrides" { preferLocalBuild = true; } ''
 
   chmod -R a+w "$data_dir"
 
-  ${glib.dev}/bin/glib-compile-schemas --strict "$schema_dir"
+  ${lib.getExe' (lib.getDev buildPackages.glib) "glib-compile-schemas"} --strict "$schema_dir"
 ''
