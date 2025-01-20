From: "duli" <duli4868@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs: make cairo optional
Date: Mon, 20 Jan 2025 09:30:07 +0000
Message-ID: <375289.patch.4fc79e674c33@nixpkgs.nixlore.dev>
In-Reply-To: <375289@nixpkgs.nixlore.dev>
References: <375289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375289/commits/4fc79e674c331edea85bd2209d56cdc7acb28859
X-GitHub-Login: kilesduli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that libxft was missing from the buildInputs of make-emacs.nix.
After a brief observation, I found that cairo and xft are mutually
exclusive options, so I made cairo optional. When `withCairo = false;`
will fallback to xft.
---
 pkgs/applications/editors/emacs/make-emacs.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
index 6ac71c07a33d..775fc03b4892 100644
--- a/pkgs/applications/editors/emacs/make-emacs.nix
+++ b/pkgs/applications/editors/emacs/make-emacs.nix
@@ -32,6 +32,7 @@
   jansson,
   libXaw,
   libXcursor,
+  libXft,
   libXi,
   libXpm,
   libgccjit,
@@ -69,6 +70,7 @@
   withAcl ? false,
   withAlsaLib ? false,
   withAthena ? false,
+  withCairo ? withX,
   withCsrc ? true,
   withDbus ? stdenv.hostPlatform.isLinux,
   withGTK3 ? withPgtk && !noGui,
@@ -333,7 +335,6 @@ mkDerivation (finalAttrs: {
     ]
     ++ lib.optionals withX [
       Xaw3d
-      cairo
       giflib
       libXaw
       libXpm
@@ -342,6 +343,12 @@ mkDerivation (finalAttrs: {
       librsvg
       libtiff
     ]
+    ++ lib.optionals withCairo [
+      cairo
+    ]
+    ++ lib.optionals (withX && !withCairo) [
+      libXft
+    ]
     ++ lib.optionals withXinput2 [
       libXi
     ]
@@ -396,8 +403,8 @@ mkDerivation (finalAttrs: {
       else if withX then
         [
           (lib.withFeatureAs true "x-toolkit" toolkit)
-          (lib.withFeature true "cairo")
-          (lib.withFeature true "xft")
+          (lib.withFeature withCairo "cairo")
+          (lib.withFeature (!withCairo) "xft")
         ]
       else if withPgtk then
         [
