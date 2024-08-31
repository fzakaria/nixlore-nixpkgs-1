From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/17] gnome.gnome-panel: prepare for move
Date: Sat, 31 Aug 2024 09:29:57 +0000
Message-ID: <338583.patch.b59cb307c5af@nixpkgs.nixlore.dev>
In-Reply-To: <338583@nixpkgs.nixlore.dev>
References: <338583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338583/commits/b59cb307c5aff4d0b54e3e6415c1d00dc7b6cb31
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome/misc/gnome-panel/wrapper.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/gnome/misc/gnome-panel/wrapper.nix b/pkgs/desktops/gnome/misc/gnome-panel/wrapper.nix
index 9fb6d3c2d1dd..a1c0dc0c0320 100644
--- a/pkgs/desktops/gnome/misc/gnome-panel/wrapper.nix
+++ b/pkgs/desktops/gnome/misc/gnome-panel/wrapper.nix
@@ -2,8 +2,7 @@
   stdenv,
   lib,
   buildEnv,
-  gnome-panel,
-  gnome-flashback,
+  gnome,
   xorg,
   glib,
   wrapGAppsHook3,
@@ -11,6 +10,8 @@
 }:
 
 let
+  inherit (gnome) gnome-panel gnome-flashback;
+
   # We always want to find the built-in panel applets.
   selectedPanelModulePackages = [
     gnome-panel
