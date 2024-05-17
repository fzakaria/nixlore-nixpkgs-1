From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/23] pantheon.wingpanel: 3.0.5 -> 8.0.1
Date: Fri, 17 May 2024 14:13:50 +0000
Message-ID: <312449.patch.21cbea6c71f3@nixpkgs.nixlore.dev>
In-Reply-To: <312449@nixpkgs.nixlore.dev>
References: <312449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312449/commits/21cbea6c71f3352f0473e2a17937976627b5f66e
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/elementary/wingpanel/compare/3.0.5...8.0.1
---
 .../pantheon/desktop/wingpanel/default.nix     | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/desktops/pantheon/desktop/wingpanel/default.nix b/pkgs/desktops/pantheon/desktop/wingpanel/default.nix
index 27e4667c2b2f..392611e6dd45 100644
--- a/pkgs/desktops/pantheon/desktop/wingpanel/default.nix
+++ b/pkgs/desktops/pantheon/desktop/wingpanel/default.nix
@@ -1,8 +1,8 @@
 { lib
 , stdenv
 , fetchFromGitHub
-, fetchpatch
 , nix-update-script
+, wayland-scanner
 , wrapGAppsHook3
 , pkg-config
 , meson
@@ -14,6 +14,7 @@
 , granite
 , gettext
 , mutter
+, wayland
 , json-glib
 , elementary-gtk-theme
 , elementary-icon-theme
@@ -21,24 +22,21 @@
 
 stdenv.mkDerivation rec {
   pname = "wingpanel";
-  version = "3.0.5";
+  version = "8.0.1";
 
   src = fetchFromGitHub {
     owner = "elementary";
     repo = pname;
     rev = version;
-    sha256 = "sha256-xowGdaH0e6y0Q2xSl0kUa01rxxoEQ0qXB3sUol0YDBA=";
+    sha256 = "sha256-c77ebUTs4D5M3//AfvtWI643n1a1sPb5Z70P+4tX3y8=";
   };
 
   patches = [
     ./indicators.patch
+  ];
 
-    # Add sorting for QuickSettings
-    # https://github.com/elementary/wingpanel/pull/516
-    (fetchpatch {
-      url = "https://github.com/elementary/wingpanel/commit/cae197c953f4332e67cf0a5457b4e54f8adc3424.patch";
-      hash = "sha256-P7Cl6M3qvh9pa1qIwWQV4XG5NoCQId+buzEChcUOapk=";
-    })
+  depsBuildBuild = [
+    pkg-config
   ];
 
   nativeBuildInputs = [
@@ -47,6 +45,7 @@ stdenv.mkDerivation rec {
     ninja
     pkg-config
     vala
+    wayland-scanner
     wrapGAppsHook3
   ];
 
@@ -58,6 +57,7 @@ stdenv.mkDerivation rec {
     json-glib
     libgee
     mutter
+    wayland
   ];
 
   preFixup = ''
