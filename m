From: "Head Gardener" <trashbin2019np@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dmenu: add conf option
Date: Thu, 08 Feb 2024 21:39:52 +0000
Message-ID: <287317.patch.90b209079a68@nixpkgs.nixlore.dev>
In-Reply-To: <287317@nixpkgs.nixlore.dev>
References: <287317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287317/commits/90b209079a68bdcbbc7f9b48728a32eec4549327
X-GitHub-Login: head-gardener
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allows users to set their own config.h file, similarly to dwm.
---
 pkgs/applications/misc/dmenu/default.nix | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/misc/dmenu/default.nix b/pkgs/applications/misc/dmenu/default.nix
index b53fab409b04..7db91ec767cf 100644
--- a/pkgs/applications/misc/dmenu/default.nix
+++ b/pkgs/applications/misc/dmenu/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, libX11, libXinerama, libXft, zlib, patches ? null }:
+{ lib, stdenv, fetchurl, libX11, libXinerama, libXft, zlib, patches ? null, conf ? null }:
 
 stdenv.mkDerivation rec {
   pname = "dmenu";
@@ -13,10 +13,17 @@ stdenv.mkDerivation rec {
 
   inherit patches;
 
-  postPatch = ''
-    sed -ri -e 's!\<(dmenu|dmenu_path|stest)\>!'"$out/bin"'/&!g' dmenu_run
-    sed -ri -e 's!\<stest\>!'"$out/bin"'/&!g' dmenu_path
-  '';
+  postPatch =
+    let
+      # Allow users to set the config.def.h file containing the configuration
+      configFile =
+        if lib.isDerivation conf || builtins.isPath conf
+        then conf else lib.writeText "config.def.h" conf;
+    in
+    ''
+      sed -ri -e 's!\<(dmenu|dmenu_path|stest)\>!'"$out/bin"'/&!g' dmenu_run
+      sed -ri -e 's!\<stest\>!'"$out/bin"'/&!g' dmenu_path
+    '' + lib.optionalString (conf != null) "cp ${configFile} config.def.h";
 
   preConfigure = ''
     sed -i "s@PREFIX = /usr/local@PREFIX = $out@g" config.mk
