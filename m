From: =?utf-8?q?Fran=C3=A7ois_Dinel?= <fdinel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gnome.shotwell: Add heif support
Date: Tue, 20 May 2025 01:41:44 +0000
Message-ID: <408919.patch.4e938058e62e@nixpkgs.nixlore.dev>
In-Reply-To: <408919@nixpkgs.nixlore.dev>
References: <408919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408919/commits/4e938058e62e79fffd15608ac36016e09507bd21
X-GitHub-Login: fdinel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shotwell/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/sh/shotwell/package.nix b/pkgs/by-name/sh/shotwell/package.nix
index 272e607725a7..ece9c9689d1f 100644
--- a/pkgs/by-name/sh/shotwell/package.nix
+++ b/pkgs/by-name/sh/shotwell/package.nix
@@ -35,6 +35,7 @@
   libsecret,
   libportal-gtk3,
   gsettings-desktop-schemas,
+  libheif,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -87,6 +88,16 @@ stdenv.mkDerivation (finalAttrs: {
     libportal-gtk3
   ];
 
+  postInstall = ''
+    # Pull in HEIF support.
+    # In postInstall to run before gappsWrapperArgsHook.
+    export GDK_PIXBUF_MODULE_FILE="${gnome._gdkPixbufCacheBuilder_DO_NOT_USE {
+      extraLoaders = [
+        libheif.out
+      ];
+    }}"
+  '';
+
   passthru = {
     updateScript = gnome.updateScript {
       packageName = "shotwell";
