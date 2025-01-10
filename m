From: "kashun" <125161677+KashunCheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darktable: fix builds on macOS
Date: Fri, 10 Jan 2025 00:55:07 +0000
Message-ID: <372522.patch.83928a4e42bf@nixpkgs.nixlore.dev>
In-Reply-To: <372522@nixpkgs.nixlore.dev>
References: <372522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372522/commits/83928a4e42bfdc8ecd39fc3c5ee5340345af0d88
X-GitHub-Login: KashunCheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/darktable/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/da/darktable/package.nix b/pkgs/by-name/da/darktable/package.nix
index df3bb7986b35..523f2aaa1541 100644
--- a/pkgs/by-name/da/darktable/package.nix
+++ b/pkgs/by-name/da/darktable/package.nix
@@ -103,7 +103,6 @@ stdenv.mkDerivation rec {
     [
       SDL2
       adwaita-icon-theme
-      alsa-lib
       cairo
       curl
       exiv2
@@ -141,7 +140,6 @@ stdenv.mkDerivation rec {
       libwebp
       libxslt
       lua
-      util-linux
       openexr_3
       openjpeg
       osm-gps-map
@@ -151,6 +149,7 @@ stdenv.mkDerivation rec {
       sqlite
     ]
     ++ lib.optionals stdenv.hostPlatform.isLinux [
+      alsa-lib
       colord
       colord-gtk
       libselinux
@@ -160,6 +159,7 @@ stdenv.mkDerivation rec {
       libxkbcommon
       libXtst
       ocl-icd
+      util-linux
     ]
     ++ lib.optional stdenv.hostPlatform.isDarwin gtk-mac-integration
     ++ lib.optional stdenv.cc.isClang llvmPackages.openmp;
