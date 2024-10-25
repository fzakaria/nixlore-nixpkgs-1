From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] libpeas: nixfmt
Date: Fri, 25 Oct 2024 01:15:02 +0000
Message-ID: <351059.patch.4fe89f7d0a4c@nixpkgs.nixlore.dev>
In-Reply-To: <351059@nixpkgs.nixlore.dev>
References: <351059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351059/commits/4fe89f7d0a4c297154ededd089037f855959c89d
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libpeas/2.x.nix | 39 ++++++++++++----------
 1 file changed, 22 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/libraries/libpeas/2.x.nix b/pkgs/development/libraries/libpeas/2.x.nix
index 2fe5e94725d7..61ced413eb81 100644
--- a/pkgs/development/libraries/libpeas/2.x.nix
+++ b/pkgs/development/libraries/libpeas/2.x.nix
@@ -1,26 +1,31 @@
-{ stdenv
-, lib
-, fetchurl
-, substituteAll
-, pkg-config
-, gi-docgen
-, gobject-introspection
-, meson
-, ninja
-, gjs
-, glib
-, lua5_1
-, vala
-, python3
-, spidermonkey_115
-, gnome
+{
+  stdenv,
+  lib,
+  fetchurl,
+  substituteAll,
+  pkg-config,
+  gi-docgen,
+  gobject-introspection,
+  meson,
+  ninja,
+  gjs,
+  glib,
+  lua5_1,
+  vala,
+  python3,
+  spidermonkey_115,
+  gnome,
 }:
 
 stdenv.mkDerivation rec {
   pname = "libpeas";
   version = "2.0.3";
 
-  outputs = [ "out" "dev" "devdoc" ];
+  outputs = [
+    "out"
+    "dev"
+    "devdoc"
+  ];
 
   src = fetchurl {
     url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
