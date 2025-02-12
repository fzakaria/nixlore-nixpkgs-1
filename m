From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] flatpak: fix building with with{DocbookDocs,GtkDoc} = false
Date: Wed, 12 Feb 2025 19:57:55 +0000
Message-ID: <381532.patch.d25a68390205@nixpkgs.nixlore.dev>
In-Reply-To: <381532@nixpkgs.nixlore.dev>
References: <381532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381532/commits/d25a68390205fe588a55e6422f0c1a017f48bb0b
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flatpak/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fl/flatpak/package.nix b/pkgs/by-name/fl/flatpak/package.nix
index ea993b6286b3..339c9337aa31 100644
--- a/pkgs/by-name/fl/flatpak/package.nix
+++ b/pkgs/by-name/fl/flatpak/package.nix
@@ -58,8 +58,8 @@
   zstd,
   withAutoSideloading ? false,
   withDocbookDocs ? true,
-  withGtkDoc ? stdenv.buildPlatform.canExecute stdenv.hostPlatform,
-  withMan ? true,
+  withGtkDoc ? withDocbookDocs && stdenv.buildPlatform.canExecute stdenv.hostPlatform,
+  withMan ? withDocbookDocs,
   withSELinuxModule ? false,
   withSystemd ? true,
 }:
@@ -74,10 +74,12 @@ stdenv.mkDerivation (finalAttrs: {
       "out"
       "dev"
     ]
-    ++ lib.optionals (withDocbookDocs || withGtkDoc) [
-      "devdoc"
+    ++ lib.optionals withDocbookDocs [
       "doc"
     ]
+    ++ lib.optionals withGtkDoc [
+      "devdoc"
+    ]
     ++ lib.optional finalAttrs.doCheck "installedTests"
     ++ lib.optional withMan "man";
 
@@ -195,6 +197,8 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonBool "auto_sideloading" withAutoSideloading)
     (lib.mesonBool "installed_tests" finalAttrs.finalPackage.doCheck)
     (lib.mesonBool "tests" finalAttrs.finalPackage.doCheck)
+    (lib.mesonEnable "docbook_docs" withDocbookDocs)
+    (lib.mesonEnable "gtkdoc" withGtkDoc)
     (lib.mesonEnable "man" withMan)
     (lib.mesonEnable "selinux_module" withSELinuxModule)
     (lib.mesonOption "dbus_config_dir" (placeholder "out" + "/share/dbus-1/system.d"))
