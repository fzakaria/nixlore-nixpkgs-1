From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] librsvg: run tests for static builds
Date: Thu, 20 Feb 2025 03:44:51 +0000
Message-ID: <383547.patch.0298e5de03a7@nixpkgs.nixlore.dev>
In-Reply-To: <383547@nixpkgs.nixlore.dev>
References: <383547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383547/commits/0298e5de03a7f98d4f31b97f0acf3dd231f209a2
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Static libtiff no longer links with LERC, so this works now.
---
 pkgs/development/libraries/librsvg/default.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/libraries/librsvg/default.nix b/pkgs/development/libraries/librsvg/default.nix
index fcd46738c997..11b9919ecdb6 100644
--- a/pkgs/development/libraries/librsvg/default.nix
+++ b/pkgs/development/libraries/librsvg/default.nix
@@ -141,18 +141,8 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonBool "tests" finalAttrs.finalPackage.doCheck)
   ];
 
-  doCheck =
-    # Probably broken MIME type detection.
-    !stdenv.isDarwin
-    &&
-      # Could be made to work, but requires the C API test to be linked
-      # with a C++ linker because
-      # librsvg -> gdk-pixbuf -> libtiff -> lerc (C++).
-      #
-      # Doesn't make sense to pursue this upstream until gdk-pixbuf
-      # itself is fixed:
-      # https://gitlab.gnome.org/GNOME/gdk-pixbuf/-/merge_requests/181
-      !stdenv.hostPlatform.isStatic;
+  # Probably broken MIME type detection.
+  doCheck = !stdenv.isDarwin;
 
   env = {
     PKG_CONFIG_GDK_PIXBUF_2_0_GDK_PIXBUF_QUERY_LOADERS = writeShellScript "gdk-pixbuf-loader-loaders-wrapped" ''
