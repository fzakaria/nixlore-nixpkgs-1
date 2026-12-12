From: "RoGreat" <roguegreat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] amethyst-mod-manager: aarch64
Date: Sat, 12 Dec 2026 06:30:16 +0000
Message-ID: <601179.patch.31977df753f8@nixpkgs.nixlore.dev>
In-Reply-To: <601179@nixpkgs.nixlore.dev>
References: <601179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601179/commits/31977df753f83cc7b99a1512b9fba9e42117658a
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amethyst-mod-manager/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/am/amethyst-mod-manager/package.nix b/pkgs/by-name/am/amethyst-mod-manager/package.nix
index ada338f236f8..9a90ed1ae58a 100644
--- a/pkgs/by-name/am/amethyst-mod-manager/package.nix
+++ b/pkgs/by-name/am/amethyst-mod-manager/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   fetchFromGitHub,
   _7zz,
   bash,
@@ -25,6 +26,8 @@
   winetricks,
   xdg-utils,
   withLoot ? true,
+  withMe3 ? !stdenv.hostPlatform.isAarch64,
+  withUmu ? !stdenv.hostPlatform.isAarch64,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
@@ -139,12 +142,12 @@ python3Packages.buildPythonApplication (finalAttrs: {
     fuse-overlayfs # non-nixos
     glib # gio, gdbus
     libarchive # bsdtar
-    me3
-    umu-launcher # umu-run
     util-linux # flock, ionice, mountpoint
     vgmstream # vgmstream-cli
     xdg-utils # xdg-open, xdg-mime, xdg-settings
-  ];
+  ]
+  ++ lib.optional withMe3 me3
+  ++ lib.optional withUmu umu-launcher; # umu-run
 
   versionCheckProgram = "${placeholder "out"}/bin/amethyst-mod-manager-cli";
   versionCheckProgramArg = "--version";
