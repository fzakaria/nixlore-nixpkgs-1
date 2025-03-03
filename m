From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mangojuice: add pciutils to $PATH
Date: Mon, 03 Mar 2025 18:44:04 +0000
Message-ID: <386800.patch.c7a31c904695@nixpkgs.nixlore.dev>
In-Reply-To: <386800@nixpkgs.nixlore.dev>
References: <386800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386800/commits/c7a31c90469519188fef6dc26ee7170d79d01d80
X-GitHub-Login: getchoo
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
