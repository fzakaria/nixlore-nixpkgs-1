From: "Atomik Punk" <atomikp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Fix formatting
Date: Tue, 20 May 2025 00:37:04 +0000
Message-ID: <408907.patch.f2d68e4f4e4e@nixpkgs.nixlore.dev>
In-Reply-To: <408907@nixpkgs.nixlore.dev>
References: <408907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408907/commits/f2d68e4f4e4efe197f3f97daab47151cf885286a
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
