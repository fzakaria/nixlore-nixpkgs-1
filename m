From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mangojuice: add pciutils to $PATH
Date: Mon, 03 Mar 2025 13:54:11 +0000
Message-ID: <386734.patch.358b36915718@nixpkgs.nixlore.dev>
In-Reply-To: <386734@nixpkgs.nixlore.dev>
References: <386734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386734/commits/358b369157182147f46234a41a0dfe348c31da1f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/radiolamp/mangojuice/blob/3cd2df5b11e7d77c9222db3034753c1aa7f70611/src/mangojuice.vala#L2173-L2199
(cherry picked from commit b5d5d642da983b5cf29faf6e7be62d9333630452)
---
 pkgs/by-name/ma/mangojuice/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/mangojuice/package.nix b/pkgs/by-name/ma/mangojuice/package.nix
index 5822ac2ceeb2..df011e10ab35 100644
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
