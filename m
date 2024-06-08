From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] cartridges: add missing build deps
Date: Sat, 08 Jun 2024 21:28:42 +0000
Message-ID: <318369.patch.2458b6ac7dca@nixpkgs.nixlore.dev>
In-Reply-To: <318369@nixpkgs.nixlore.dev>
References: <318369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318369/commits/2458b6ac7dca849199fe1c682486c352ff46462f
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cartridges/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ca/cartridges/package.nix b/pkgs/by-name/ca/cartridges/package.nix
index 224e13a8744b..31ddaf419bfc 100644
--- a/pkgs/by-name/ca/cartridges/package.nix
+++ b/pkgs/by-name/ca/cartridges/package.nix
@@ -2,12 +2,14 @@
   lib,
   fetchFromGitHub,
   python3Packages,
+  appstream,
   blueprint-compiler,
   desktop-file-utils,
   gobject-introspection,
   libadwaita,
   meson,
   ninja,
+  pkg-config,
   wrapGAppsHook4,
 }:
 python3Packages.buildPythonApplication rec {
@@ -26,11 +28,13 @@ python3Packages.buildPythonApplication rec {
   mesonFlags = [ "-Dtiff_compression=jpeg" ];
 
   nativeBuildInputs = [
+    appstream
     blueprint-compiler
     desktop-file-utils
     gobject-introspection
     meson
     ninja
+    pkg-config
     wrapGAppsHook4
   ];
 
