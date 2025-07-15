From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 083/100] libavif: fix cmake files
Date: Tue, 15 Jul 2025 10:59:53 +0000
Message-ID: <425387.patch.c3d90468fffe@nixpkgs.nixlore.dev>
In-Reply-To: <425387@nixpkgs.nixlore.dev>
References: <425387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425387/commits/c3d90468fffe13141eeeb3624332755cb9004692
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libavif/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libavif/package.nix b/pkgs/by-name/li/libavif/package.nix
index fddc260fc8c4..1f300efe0ffb 100644
--- a/pkgs/by-name/li/libavif/package.nix
+++ b/pkgs/by-name/li/libavif/package.nix
@@ -98,7 +98,6 @@ stdenv.mkDerivation rec {
       GDK_PIXBUF_MODULEDIR=${gdkPixbufModuleDir} \
       GDK_PIXBUF_MODULE_FILE=${gdkPixbufModuleFile} \
       gdk-pixbuf-query-loaders --update-cache
-
     ''
     # Cross-compiled gdk-pixbuf doesn't support thumbnailers
     + lib.optionalString (stdenv.hostPlatform == stdenv.buildPlatform) ''
@@ -107,6 +106,11 @@ stdenv.mkDerivation rec {
         --set GDK_PIXBUF_MODULE_FILE ${gdkPixbufModuleFile}
     '';
 
+  postFixup = ''
+    substituteInPlace $dev/lib/cmake/libavif/libavif-config.cmake \
+      --replace-fail "_IMPORT_PREFIX \"$out\"" "_IMPORT_PREFIX \"$dev\""
+  '';
+
   meta = {
     description = "C implementation of the AV1 Image File Format";
     longDescription = ''
