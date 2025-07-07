From: "Tim Dengel" <tim.dengel.debian@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gthumb: build with libjxl
Date: Mon, 07 Jul 2025 21:19:50 +0000
Message-ID: <423316.patch.5ca4c0c09d72@nixpkgs.nixlore.dev>
In-Reply-To: <423316@nixpkgs.nixlore.dev>
References: <423316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423316/commits/5ca4c0c09d72a84b0d4eea2192a42008d7c5ccfc
X-GitHub-Login: dengelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build gthumb with libjxl support, so it can properly open JXL images
---
 pkgs/by-name/gt/gthumb/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/gt/gthumb/package.nix b/pkgs/by-name/gt/gthumb/package.nix
index 8f8e610c5ba7..7473b14d885e 100644
--- a/pkgs/by-name/gt/gthumb/package.nix
+++ b/pkgs/by-name/gt/gthumb/package.nix
@@ -19,6 +19,7 @@
   gtk3,
   gsettings-desktop-schemas,
   libchamplain,
+  libjxl,
   librsvg,
   libwebp,
   libX11,
@@ -74,6 +75,7 @@ stdenv.mkDerivation (finalAttrs: {
     libchamplain
     libheif
     libjpeg
+    libjxl
     libraw
     librsvg
     libsecret
@@ -85,6 +87,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   mesonFlags = [
     "-Dlibchamplain=true"
+    "-Dlibjxl=true"
     (lib.mesonBool "webservices" withWebservices)
   ];
 
