From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xfce.libxfce4util: 4.20.0 -> 4.20.1
Date: Tue, 25 Mar 2025 14:27:00 +0000
Message-ID: <393090.patch.ce2d5c051b13@nixpkgs.nixlore.dev>
In-Reply-To: <393090@nixpkgs.nixlore.dev>
References: <393090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393090/commits/ce2d5c051b13b6ef449ffdcf60095b6549c8eca4
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/xfce/libxfce4util/-/compare/libxfce4util-4.20.0...libxfce4util-4.20.1
---
 .../xfce/core/libxfce4util/default.nix        | 21 +++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/pkgs/desktops/xfce/core/libxfce4util/default.nix b/pkgs/desktops/xfce/core/libxfce4util/default.nix
index 620141aac698..dfc8f206f3db 100644
--- a/pkgs/desktops/xfce/core/libxfce4util/default.nix
+++ b/pkgs/desktops/xfce/core/libxfce4util/default.nix
@@ -2,6 +2,7 @@
   stdenv,
   mkXfceDerivation,
   lib,
+  python3,
   vala,
   glib,
   withIntrospection ?
@@ -14,19 +15,27 @@
 mkXfceDerivation {
   category = "xfce";
   pname = "libxfce4util";
-  version = "4.20.0";
+  version = "4.20.1";
 
-  sha256 = "sha256-0qbJSCXHsVz3XILHICFhciyz92LgMZiR7XFLAESHRGQ=";
+  sha256 = "sha256-QlT5ev4NhjR/apbgYQsjrweJ2IqLySozLYLzCAnmkfM=";
 
-  nativeBuildInputs = lib.optionals withIntrospection [
-    gobject-introspection
-    vala # vala bindings require GObject introspection
-  ];
+  nativeBuildInputs =
+    [
+      python3
+    ]
+    ++ lib.optionals withIntrospection [
+      gobject-introspection
+      vala # vala bindings require GObject introspection
+    ];
 
   propagatedBuildInputs = [
     glib
   ];
 
+  postPatch = ''
+    patchShebangs xdt-gen-visibility
+  '';
+
   meta = with lib; {
     description = "Extension library for Xfce";
     mainProgram = "xfce4-kiosk-query";
