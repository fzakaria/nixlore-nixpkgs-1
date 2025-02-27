From: "oosquare" <oosquare@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lx-music-desktop: 2.9.0 -> 2.10.0
Date: Thu, 27 Feb 2025 01:16:40 +0000
Message-ID: <385435.patch.188e003910a9@nixpkgs.nixlore.dev>
In-Reply-To: <385435@nixpkgs.nixlore.dev>
References: <385435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385435/commits/188e003910a971091bc252a515dce6c9ebe5f59c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/lyswhut/lx-music-desktop/releases/tag/v2.10.0
(cherry picked from commit 5a69b0c17b458726fd0a72bb06ea4fc960ab80c5)
---
 pkgs/by-name/lx/lx-music-desktop/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/lx/lx-music-desktop/package.nix b/pkgs/by-name/lx/lx-music-desktop/package.nix
index b0d50b49a71a..a5848d05b173 100644
--- a/pkgs/by-name/lx/lx-music-desktop/package.nix
+++ b/pkgs/by-name/lx/lx-music-desktop/package.nix
@@ -7,14 +7,14 @@
   dpkg,
   libGL,
   systemd,
-  electron_30,
+  electron_32,
 
   commandLineArgs ? "",
 }:
 
 let
   pname = "lx-music-desktop";
-  version = "2.9.0";
+  version = "2.10.0";
 
   buildUrl =
     version: arch:
@@ -23,17 +23,17 @@ let
   srcs = {
     x86_64-linux = fetchurl {
       url = buildUrl version "amd64";
-      hash = "sha256-krjC3vAwTMzlWJJIuJmYzFtN/Z/IINnzooUtlONeUM0=";
+      hash = "sha256-btNB8XFCJij1wUVZoWaa55vZn5n1gsKSMnEbQPTd9lg=";
     };
 
     aarch64-linux = fetchurl {
       url = buildUrl version "arm64";
-      hash = "sha256-734hTi/vgSrLAks+CV1vxrrZfSShnpExlO0JWUc4oUE=";
+      hash = "sha256-GVTzxTV7bM4AWZ+Xfb70fyedDMIa9eX/YwnGkm3WOsk=";
     };
 
     armv7l-linux = fetchurl {
       url = buildUrl version "armv7l";
-      hash = "sha256-e4Elipw7MzO+3XmmGlZfLDFgSph0by5Xy6FtYCie/38=";
+      hash = "sha256-3zttIk+A4BpG0W196LzgTJ5WeqWvLjqPFz6e9RCGlJo=";
     };
   };
 
@@ -71,7 +71,7 @@ stdenv.mkDerivation {
   '';
 
   postFixup = ''
-    makeWrapper ${electron_30}/bin/electron $out/bin/lx-music-desktop \
+    makeWrapper ${electron_32}/bin/electron $out/bin/lx-music-desktop \
         --add-flags $out/opt/lx-music-desktop/resources/app.asar \
         --prefix LD_LIBRARY_PATH : "${runtimeLibs}" \
         --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}" \
