From: "Mathieu Leborgne" <101802281+matleborgne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fluent-gtk-theme: let user choose icon
Date: Tue, 20 May 2025 11:40:10 +0000
Message-ID: <409043.patch.b290657e53d4@nixpkgs.nixlore.dev>
In-Reply-To: <409043@nixpkgs.nixlore.dev>
References: <409043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409043/commits/b290657e53d4879a042c1a410af4f007c232960f
X-GitHub-Login: matleborgne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Available icons are described in the original project : https://github.com/vinceliuice/Fluent-gtk-theme#Installation
---
 pkgs/by-name/fl/fluent-gtk-theme/package.nix | 27 ++++++++++++++++++--
 1 file changed, 25 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fl/fluent-gtk-theme/package.nix b/pkgs/by-name/fl/fluent-gtk-theme/package.nix
index 5bbc44052e29..b6eaa2ec1152 100644
--- a/pkgs/by-name/fl/fluent-gtk-theme/package.nix
+++ b/pkgs/by-name/fl/fluent-gtk-theme/package.nix
@@ -6,6 +6,7 @@
   gtk-engine-murrine,
   jdupes,
   sassc,
+  iconVariants ? [ ], # default: default
   themeVariants ? [ ], # default: blue
   colorVariants ? [ ], # default: all
   sizeVariants ? [ ], # default: standard
@@ -15,7 +16,29 @@
 let
   pname = "fluent-gtk-theme";
 in
-lib.checkListOfEnum "${pname}: theme variants"
+lib.checkListOfEnum "${pname}: icon variants"
+  [
+    "default"
+    "apple"
+    "simple"
+    "gnome"
+    "ubuntu"
+    "arch"
+    "manjaro"
+    "fedora"
+    "debian"
+    "void"
+    "opensuse"
+    "popos"
+    "mxlinux"
+    "zorin"
+    "endeavouros"
+    "tux"
+    "nixos"
+  ]
+  iconVariants
+  lib.checkListOfEnum
+  "${pname}: theme variants"
   [
     "default"
     "purple"
@@ -87,7 +110,7 @@ lib.checkListOfEnum "${pname}: theme variants"
         ${lib.optionalString (colorVariants != [ ]) "--color " + toString colorVariants} \
         ${lib.optionalString (sizeVariants != [ ]) "--size " + toString sizeVariants} \
         ${lib.optionalString (tweaks != [ ]) "--tweaks " + toString tweaks} \
-        --icon nixos \
+        ${lib.optionalString (iconVariants != [ ]) "--icon " + builtins.toString iconVariants} \
         --dest $out/share/themes
 
       jdupes --quiet --link-soft --recurse $out/share
