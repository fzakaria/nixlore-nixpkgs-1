From: =?utf-8?q?Fran=C3=A7ois_Dinel?= <fdinel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Fix formatting
Date: Tue, 20 May 2025 01:41:45 +0000
Message-ID: <408919.patch.ab4c9d06524c@nixpkgs.nixlore.dev>
In-Reply-To: <408919@nixpkgs.nixlore.dev>
References: <408919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408919/commits/ab4c9d06524cc6d91ea60216dfc580836fe568c1
X-GitHub-Login: fdinel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shotwell/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sh/shotwell/package.nix b/pkgs/by-name/sh/shotwell/package.nix
index ece9c9689d1f..e745c4c2f318 100644
--- a/pkgs/by-name/sh/shotwell/package.nix
+++ b/pkgs/by-name/sh/shotwell/package.nix
@@ -91,11 +91,13 @@ stdenv.mkDerivation (finalAttrs: {
   postInstall = ''
     # Pull in HEIF support.
     # In postInstall to run before gappsWrapperArgsHook.
-    export GDK_PIXBUF_MODULE_FILE="${gnome._gdkPixbufCacheBuilder_DO_NOT_USE {
-      extraLoaders = [
-        libheif.out
-      ];
-    }}"
+    export GDK_PIXBUF_MODULE_FILE="${
+      gnome._gdkPixbufCacheBuilder_DO_NOT_USE {
+        extraLoaders = [
+          libheif.out
+        ];
+      }
+    }"
   '';
 
   passthru = {
