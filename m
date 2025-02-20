From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] librsvg: fix static
Date: Thu, 20 Feb 2025 03:44:26 +0000
Message-ID: <383547.patch.3964fde0b0ca@nixpkgs.nixlore.dev>
In-Reply-To: <383547@nixpkgs.nixlore.dev>
References: <383547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383547/commits/3964fde0b0ca73637f4e9499de04faa84737a7b7
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/librsvg/default.nix | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/librsvg/default.nix b/pkgs/development/libraries/librsvg/default.nix
index d78cac09cb41..fcd46738c997 100644
--- a/pkgs/development/libraries/librsvg/default.nix
+++ b/pkgs/development/libraries/librsvg/default.nix
@@ -27,6 +27,8 @@
   vala,
   writeShellScript,
   shared-mime-info,
+  # Requires building a cdylib.
+  withPixbufLoader ? !stdenv.hostPlatform.isStatic,
   withIntrospection ?
     lib.meta.availableOn stdenv.hostPlatform gobject-introspection
     && stdenv.hostPlatform.emulatorAvailable buildPackages,
@@ -134,12 +136,23 @@ stdenv.mkDerivation (finalAttrs: {
   mesonFlags = [
     "-Dtriplet=${stdenv.hostPlatform.rust.rustcTarget}"
     (lib.mesonEnable "introspection" withIntrospection)
+    (lib.mesonEnable "pixbuf-loader" withPixbufLoader)
     (lib.mesonEnable "vala" withIntrospection)
     (lib.mesonBool "tests" finalAttrs.finalPackage.doCheck)
   ];
 
-  # Probably broken MIME type detection.
-  doCheck = !stdenv.isDarwin;
+  doCheck =
+    # Probably broken MIME type detection.
+    !stdenv.isDarwin
+    &&
+      # Could be made to work, but requires the C API test to be linked
+      # with a C++ linker because
+      # librsvg -> gdk-pixbuf -> libtiff -> lerc (C++).
+      #
+      # Doesn't make sense to pursue this upstream until gdk-pixbuf
+      # itself is fixed:
+      # https://gitlab.gnome.org/GNOME/gdk-pixbuf/-/merge_requests/181
+      !stdenv.hostPlatform.isStatic;
 
   env = {
     PKG_CONFIG_GDK_PIXBUF_2_0_GDK_PIXBUF_QUERY_LOADERS = writeShellScript "gdk-pixbuf-loader-loaders-wrapped" ''
