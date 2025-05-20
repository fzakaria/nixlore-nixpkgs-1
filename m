From: "Atomik Punk" <atomikp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gnome.shotwell: Add heif support
Date: Tue, 20 May 2025 00:37:03 +0000
Message-ID: <408907.patch.f9d5c9f9c49b@nixpkgs.nixlore.dev>
In-Reply-To: <408907@nixpkgs.nixlore.dev>
References: <408907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408907/commits/f9d5c9f9c49bc5a862305ab001143010405da0c6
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
