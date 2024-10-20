From: =?utf-8?q?Kasper_Ga=C5=82kowski?= <galkowskikasper@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/19] cl-gtk4, cl-gtk4.adw, cl-gtk4.webkit2: update to tip of trunk
Date: Sun, 20 Oct 2024 01:20:16 +0000
Message-ID: <349892.patch.e5b1a1042e2c@nixpkgs.nixlore.dev>
In-Reply-To: <349892@nixpkgs.nixlore.dev>
References: <349892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349892/commits/e5b1a1042e2c5d1eead5def339ee0cdeee714a11
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cl-gtk4.webkit2 was updated to work with webkit6 and renamed to cl-gtk4.webkit
---
 pkgs/development/lisp-modules/packages.nix | 33 ++++++++--------------
 1 file changed, 12 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/lisp-modules/packages.nix b/pkgs/development/lisp-modules/packages.nix
index f24f14d34187..bced196f266c 100644
--- a/pkgs/development/lisp-modules/packages.nix
+++ b/pkgs/development/lisp-modules/packages.nix
@@ -245,13 +245,14 @@ let
     src = pkgs.fetchFromGitHub {
       owner = "bohonghuang";
       repo = "cl-gtk4";
-      rev = "e18f621b996fd986d9829d590203c690440dee64";
-      hash = "sha256-++qydw6db4O3m+DAjutVPN8IuePOxseo9vhWEvwiR6E=";
+      rev = "ff60e3495cdbba5c09d0bb8aa49f3184cc060c8e";
+      hash = "sha256-06cyPf+5z+GE3YvZEJ67kC281nkwRz/hoaykTISsni0=";
     };
     lispLibs = with self; [
       cl-gobject-introspection-wrapper
       cl-glib
-      cl-glib_dot_gio
+      cl-gio
+      cl-gobject
     ];
     nativeBuildInputs = [
       pkgs.gobject-introspection
@@ -264,13 +265,8 @@ let
 
   cl-gtk4_dot_adw = build-asdf-system {
     pname = "cl-gtk4.adw";
-    version = "1.0.0";
-    src = pkgs.fetchFromGitHub {
-      owner = "bohonghuang";
-      repo = "cl-gtk4";
-      rev = "e18f621b996fd986d9829d590203c690440dee64";
-      hash = "sha256-++qydw6db4O3m+DAjutVPN8IuePOxseo9vhWEvwiR6E=";
-    };
+    version = self.cl-gtk4.version;
+    src = self.cl-gtk4.src;
     lispLibs = with self; [
       cl-gobject-introspection-wrapper
       cl-gtk4
@@ -283,15 +279,12 @@ let
     ];
   };
 
-  cl-gtk4_dot_webkit2 = build-asdf-system {
-    pname = "cl-gtk4.webkit2";
-    version = "1.0.0";
-    src = pkgs.fetchFromGitHub {
-      owner = "bohonghuang";
-      repo = "cl-gtk4";
-      rev = "e18f621b996fd986d9829d590203c690440dee64";
-      hash = "sha256-++qydw6db4O3m+DAjutVPN8IuePOxseo9vhWEvwiR6E=";
-    };
+  cl-gtk4_dot_webkit2 = throw "cl-gtk4_dot_webkit2 was replaced by cl-gtk4_dot_webkit";
+
+  cl-gtk4_dot_webkit = build-asdf-system {
+    pname = "cl-gtk4.webkit";
+    version = self.cl-gtk4.version;
+    src = self.cl-gtk4.src;
     lispLibs = with self; [
       cl-gobject-introspection-wrapper
       cl-gtk4
@@ -302,8 +295,6 @@ let
     nativeLibs = [
       pkgs.webkitgtk_6_0
     ];
-    # Requires old webkitgtk_5_0 which was replaced by webkitgtk_6_0
-    meta.broken = true;
   };
 
   cl-avro = build-asdf-system {
