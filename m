From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] flatpak: 1.16.0 -> 1.16.1
Date: Sun, 25 May 2025 10:00:11 +0000
Message-ID: <410753.patch.6a6cc9ca37d5@nixpkgs.nixlore.dev>
In-Reply-To: <410753@nixpkgs.nixlore.dev>
References: <410753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410753/commits/6a6cc9ca37d52c586d77ce59d020a85de6345eec
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/flatpak/flatpak/releases/tag/1.16.1
(cherry picked from commit 65c2222c22d35803ec859d9b21749a003d73f5c0)
---
 pkgs/by-name/fl/flatpak/package.nix | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/fl/flatpak/package.nix b/pkgs/by-name/fl/flatpak/package.nix
index 42620c2c4b7d..382b91393d8d 100644
--- a/pkgs/by-name/fl/flatpak/package.nix
+++ b/pkgs/by-name/fl/flatpak/package.nix
@@ -14,7 +14,6 @@
   docbook-xsl-nons,
   docbook_xml_dtd_45,
   fetchurl,
-  fetchpatch,
   fuse3,
   gdk-pixbuf,
   gettext,
@@ -81,7 +80,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "flatpak";
-  version = "1.16.0";
+  version = "1.16.1";
 
   # TODO: split out lib once we figure out what to do with triggerdir
   outputs =
@@ -100,7 +99,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://github.com/flatpak/flatpak/releases/download/${finalAttrs.version}/flatpak-${finalAttrs.version}.tar.xz";
-    hash = "sha256-ywrFZa3LYhJ8bRHtUO5wRNaoNvppw1Sy9LZAoiv6Syo=";
+    hash = "sha256-K0fo8tkNNdKTOe144abquzbu+pz6WlyjsNHydQLENnU=";
   };
 
   patches =
@@ -121,12 +120,6 @@ stdenv.mkDerivation (finalAttrs: {
       # The icon validator needs to access the gdk-pixbuf loaders in the Nix store
       # and cannot bind FHS paths since those are not available on NixOS.
       finalAttrs.passthru.icon-validator-patch
-
-      (fetchpatch {
-        name = "static.patch";
-        url = "https://github.com/flatpak/flatpak/commit/114c22e814fc28243585915321b8e943471c377f.patch";
-        hash = "sha256-3JLzG74myBTssXQau0Ei5rpthy93Va7xb2MHRnJ3kaI=";
-      })
     ]
     ++ lib.optionals finalAttrs.doCheck [
       # Hardcode paths used by tests and change test runtime generation to use files from Nix store.
