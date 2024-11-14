From: "Jordan Williams" <jordan@jwillikers.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gtk3, gtk4: only include libxkbcommon dependency when Wayland is enabled
Date: Thu, 14 Nov 2024 15:56:34 +0000
Message-ID: <355930.patch.fa5e705c528c@nixpkgs.nixlore.dev>
In-Reply-To: <355930@nixpkgs.nixlore.dev>
References: <355930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355930/commits/fa5e705c528cfb955d3e302342ae8ca6e9c2c2b9
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gtk/-/blame/gtk-3-24/meson.build?ref_type=heads#L441
---
 pkgs/development/libraries/gtk/3.x.nix | 3 ++-
 pkgs/development/libraries/gtk/4.x.nix | 2 +-
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/gtk/3.x.nix b/pkgs/development/libraries/gtk/3.x.nix
index 984ab02bf645..d58d95f2a285 100644
--- a/pkgs/development/libraries/gtk/3.x.nix
+++ b/pkgs/development/libraries/gtk/3.x.nix
@@ -117,13 +117,14 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    libxkbcommon
     (libepoxy.override { inherit x11Support; })
     isocodes
   ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
     AppKit
   ] ++ lib.optionals trackerSupport [
     tinysparql
+  ] ++ lib.optionals waylandSupport [
+    libxkbcommon
   ];
   #TODO: colord?
 
diff --git a/pkgs/development/libraries/gtk/4.x.nix b/pkgs/development/libraries/gtk/4.x.nix
index 8a79a06560fc..df52089f63e3 100644
--- a/pkgs/development/libraries/gtk/4.x.nix
+++ b/pkgs/development/libraries/gtk/4.x.nix
@@ -110,7 +110,6 @@ stdenv.mkDerivation (finalAttrs: {
   ] ++ finalAttrs.setupHooks;
 
   buildInputs = [
-    libxkbcommon
     libpng
     libtiff
     libjpeg
@@ -136,6 +135,7 @@ stdenv.mkDerivation (finalAttrs: {
     tinysparql
   ] ++ lib.optionals waylandSupport [
     libGL
+    libxkbcommon
     wayland
     wayland-protocols
   ] ++ lib.optionals xineramaSupport [
