From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lasso: fix build with xmlsec >=1.3
Date: Fri, 23 Aug 2024 18:57:50 +0000
Message-ID: <336839.patch.6a6ce44d532d@nixpkgs.nixlore.dev>
In-Reply-To: <336839@nixpkgs.nixlore.dev>
References: <336839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336839/commits/6a6ce44d532d0b89ef1136a5eb3cf7dee9dad2a6
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/lasso/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/libraries/lasso/default.nix b/pkgs/development/libraries/lasso/default.nix
index e3f91c3d827c..7b2965f1f730 100644
--- a/pkgs/development/libraries/lasso/default.nix
+++ b/pkgs/development/libraries/lasso/default.nix
@@ -1,6 +1,7 @@
 { lib, stdenv
 , autoreconfHook
 , fetchurl
+, fetchpatch
 , glib
 , gobject-introspection
 , gtk-doc
@@ -23,6 +24,14 @@ stdenv.mkDerivation rec {
     hash = "sha256-ahgxv9v49CTHUIq6R7BF1RNB7A/ekSLziwuGsJbvUz4=";
   };
 
+  patches = [
+    # Fix build with xmlsec 1.3.0
+    (fetchpatch {
+      url = "https://git.entrouvert.org/entrouvert/lasso/commit/ffaddeb015a61db3e52c391de00430107a23e2f1.patch";
+      hash = "sha256-D2npxpIuR/KrNYiKO3KXCvHEb/XVXUKIP0HQUd+w56k=";
+    })
+  ];
+
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
