From: "Pavel Sobolev" <contact@paveloom.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] text-engine: refactor
Date: Sun, 29 Dec 2024 10:14:13 +0000
Message-ID: <369058.patch.9ba7647102a4@nixpkgs.nixlore.dev>
In-Reply-To: <369058@nixpkgs.nixlore.dev>
References: <369058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369058/commits/9ba7647102a4934e15424bf5850c9002c980ecd5
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/text-engine/package.nix | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/te/text-engine/package.nix b/pkgs/by-name/te/text-engine/package.nix
index 434cdbb78326..554524c3605d 100644
--- a/pkgs/by-name/te/text-engine/package.nix
+++ b/pkgs/by-name/te/text-engine/package.nix
@@ -1,16 +1,18 @@
 {
-  stdenv,
   lib,
+  stdenv,
   fetchFromGitHub,
   fetchpatch,
+
+  gobject-introspection,
+  gtk4,
   meson,
   ninja,
-  json-glib,
-  gtk4,
-  libxml2,
-  gobject-introspection,
   pkg-config,
+
+  json-glib,
   libadwaita,
+  libxml2,
 }:
 
 stdenv.mkDerivation rec {
@@ -45,14 +47,14 @@ stdenv.mkDerivation rec {
     libxml2
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Rich text framework for GTK";
     mainProgram = "text-engine-demo";
     homepage = "https://github.com/mjakeman/text-engine";
-    license = with licenses; [
+    license = with lib.licenses; [
       mpl20
       lgpl21Plus
     ];
-    maintainers = with maintainers; [ foo-dogsquared ];
+    maintainers = with lib.maintainers; [ foo-dogsquared ];
   };
 }
