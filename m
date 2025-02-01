From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] mangojuice: add pciutils to $PATH
Date: Sat, 01 Feb 2025 08:21:06 +0000
Message-ID: <378470.patch.a4fc173e1a04@nixpkgs.nixlore.dev>
In-Reply-To: <378470@nixpkgs.nixlore.dev>
References: <378470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378470/commits/a4fc173e1a04a34f5ca58850e9de164a6deb2ab3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/radiolamp/mangojuice/blob/3cd2df5b11e7d77c9222db3034753c1aa7f70611/src/mangojuice.vala#L2173-L2199
---
 pkgs/by-name/ma/mangojuice/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/mangojuice/package.nix b/pkgs/by-name/ma/mangojuice/package.nix
index 2f89d5d72f38..ae807d65288b 100644
--- a/pkgs/by-name/ma/mangojuice/package.nix
+++ b/pkgs/by-name/ma/mangojuice/package.nix
@@ -12,6 +12,7 @@
   libadwaita,
   glib,
   libgee,
+  pciutils,
   wrapGAppsHook4,
 
   mangohud,
@@ -55,8 +56,9 @@ stdenv.mkDerivation (finalAttrs: {
     let
       path = lib.makeBinPath [
         mangohud
-        mesa-demos
-        vulkan-tools
+        mesa-demos # glxgears
+        pciutils # lspci
+        vulkan-tools # vkcube
       ];
     in
     ''
