From: "Martin Messer" <martin.messer@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdm/gnome: make login screen icon configurable
Date: Wed, 03 Jan 2024 16:37:16 +0000
Message-ID: <278516.patch.eb4f2dc24ce8@nixpkgs.nixlore.dev>
In-Reply-To: <278516@nixpkgs.nixlore.dev>
References: <278516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278516/commits/eb4f2dc24ce8c3f529474a71970aa11f58801a10
X-GitHub-Login: messemar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome/core/gdm/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/desktops/gnome/core/gdm/default.nix b/pkgs/desktops/gnome/core/gdm/default.nix
index 25f9fe8c6340..5396f8db35b2 100644
--- a/pkgs/desktops/gnome/core/gdm/default.nix
+++ b/pkgs/desktops/gnome/core/gdm/default.nix
@@ -29,13 +29,14 @@
 , dbus
 , nixos-icons
 , runCommand
+, loginScreenIcon ? "${nixos-icons}/share/icons/hicolor/scalable/apps/nix-snowflake-white.svg"
 }:
 
 let
 
   override = substituteAll {
     src = ./org.gnome.login-screen.gschema.override;
-    icon = "${nixos-icons}/share/icons/hicolor/scalable/apps/nix-snowflake-white.svg";
+    icon = loginScreenIcon;
   };
 
 in
