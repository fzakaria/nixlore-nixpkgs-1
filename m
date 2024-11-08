From: "Bu Kun" <65808665+pokon548@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wechat-uos: Remove libuosdevicea and license as they no longer needed in 4.0.0.21
Date: Fri, 08 Nov 2024 02:48:38 +0000
Message-ID: <354378.patch.fd10acfd9427@nixpkgs.nixlore.dev>
In-Reply-To: <354378@nixpkgs.nixlore.dev>
References: <354378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354378/commits/fd10acfd9427c5d497afc732a1f61e6935650095
X-GitHub-Login: pokon548
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/wechat-uos/libuosdevicea.c | 44 -----------
 pkgs/by-name/we/wechat-uos/package.nix     | 85 ----------------------
 2 files changed, 129 deletions(-)
 delete mode 100644 pkgs/by-name/we/wechat-uos/libuosdevicea.c

diff --git a/pkgs/by-name/we/wechat-uos/libuosdevicea.c b/pkgs/by-name/we/wechat-uos/libuosdevicea.c
deleted file mode 100644
index 0cdc0cecde7d..000000000000
--- a/pkgs/by-name/we/wechat-uos/libuosdevicea.c
+++ /dev/null
@@ -1,44 +0,0 @@
-// taken from https://aur.archlinux.org/cgit/aur.git/tree/libuosdevicea.c?h=wechat-universal
-
-/*
- * licensestub - compat layer for libuosdevicea
- * Copyright (C) 2024 Zephyr Lykos <self@mochaa.ws>
- * Copyright (C) 2024 Guoxin "7Ji" Pu <pugokushin@gmail.com>
- *
- * This program is free software; you can redistribute it and/or modify
- * it under the terms of the GNU General Public License as published by
- * the Free Software Foundation; either version 2 of the License, or
- * (at your option) any later version.
- *
- * This program is distributed in the hope that it will be useful,
- * but WITHOUT ANY WARRANTY; without even the implied warranty of
- * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
- * GNU General Public License for more details.
- *
- * You should have received a copy of the GNU General Public License
- * along with this program; if not, write to the Free Software
- * Foundation, Inc., 51 Franklin Street, Fifth Floor, Boston, MA 02110-1301, USA.
- *
- */
-#define _GNU_SOURCE
-
-#include <string.h>
-
-#define declare_string_getter(suffix, constant) void uos_get_##suffix(char *const restrict out) { if (out) strcpy(out, constant); }
-
-declare_string_getter(mac,      // MAC address with colon stripped
-    "000000000000")
-declare_string_getter(hddsninfo,
-    "SN")
-declare_string_getter(hwserial, // MD5 of hddsninfo
-    "92666505ce75444ee14be2ebc2f10a60")
-declare_string_getter(mb_sn,    // hardcoded
-    "E50022008800015957007202c59a1a8-3981-2020-0810-204909000000")
-declare_string_getter(osver, 
-    "UnionTech OS Desktop")
-declare_string_getter(licensetoken, 
-    "djEsdjEsMSwyLDk5QUFFN0FBQVdRQjk5OFhKS0FIU1QyOTQsMTAsOTI2NjY1MDVjZTc1NDQ0ZWUxNGJlMmViYzJmMTBhNjAsQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUE6ZjA3NjAwYzZkNmMyMDkyMDBkMzE5YzU2OThmNTc3MGRlYWY1NjAyZTY5MzUxZTczNjI2NjlhNzIyZTBkNTJiOTNhYzk0MmM3YTNkZTgxNjIxMmUwMDA1NTUwODg4N2NlMDQ4ODMyNTExY2JhNGFiMjdmYzlmZjMyYzFiNTYwNjMwZDI3ZDI2NmE5ZGIxZDQ0N2QxYjNlNTNlNTVlOTY1MmU5YTU4OGY0NWYzMTMwZDE0NDc4MTRhM2FmZjRlZGNmYmNkZjhjMmFiMDc5OWYwNGVmYmQ2NjdiNGYwYzEwNDhkYzExNjYwZWU1NTdlNTdmNzBlNjA1N2I0NThkMDgyOA==")
-
-int uos_is_active() {
-    return 0;
-}
diff --git a/pkgs/by-name/we/wechat-uos/package.nix b/pkgs/by-name/we/wechat-uos/package.nix
index 63b47dde8500..6f156b279d1a 100644
--- a/pkgs/by-name/we/wechat-uos/package.nix
+++ b/pkgs/by-name/we/wechat-uos/package.nix
@@ -2,7 +2,6 @@
 , stdenv
 , lib
 , fetchurl
-, requireFile
 , dpkg
 , nss
 , nspr
@@ -45,21 +44,6 @@
 , libnotify
 , buildFHSEnv
 , writeShellScript
-, /**
-  License for wechat-uos, packed in a gz archive named "license.tar.gz".
-  It should have the following files:
-  license.tar.gz
-  ├── etc
-  │   ├── lsb-release
-  │   └── os-release
-  └── var
-      ├── lib
-      │   └── uos-license
-      │       └── .license.json
-      └── uos
-          └── .license.key
-  */
-  uosLicense ? null
 }:
 let
   # zerocallusedregs hardening breaks WeChat
@@ -72,79 +56,16 @@ let
     name = "wechat-uos-env";
     buildCommand = ''
       mkdir -p $out/etc
-      mkdir -p $out/lib/license
       mkdir -p $out/usr/bin
       mkdir -p $out/usr/share
       mkdir -p $out/opt
       mkdir -p $out/var
 
       ln -s ${wechat}/opt/* $out/opt/
-      ln -s ${wechat}/usr/lib/wechat-uos/license/etc/os-release  $out/etc/os-release
-      ln -s ${wechat}/usr/lib/wechat-uos/license/etc/lsb-release  $out/etc/lsb-release
-      ln -s ${wechat}/usr/lib/wechat-uos/license/var/*  $out/var/
-      ln -s ${wechat}/usr/lib/wechat-uos/license/libuosdevicea.so $out/lib/license/
     '';
     preferLocalBuild = true;
   };
 
-  uosLicenseUnzipped = stdenvNoCC.mkDerivation {
-    name = "uos-license-unzipped";
-    src =
-      if uosLicense == null then
-        requireFile
-          {
-            name = "license.tar.gz";
-            url = "https://www.uniontech.com";
-            hash = "sha256-U3YAecGltY8vo9Xv/h7TUjlZCyiIQdgSIp705VstvWk=";
-          } else uosLicense;
-
-    installPhase = ''
-      runHook preInstall
-
-      mkdir -p $out
-      cp -r * $out/
-
-      runHook postInstall
-    '';
-    outputHashAlgo = "sha256";
-    outputHashMode = "recursive";
-    outputHash = "sha256-pNftwtUZqBsKBSPQsEWlYLlb6h2Xd9j56ZRMi8I82ME=";
-  };
-
-  libuosdevicea = stdenv.mkDerivation rec {
-    name = "libuosdevicea";
-    src = ./libuosdevicea.c;
-
-    unpackPhase = ''
-      runHook preUnpack
-
-      cp ${src} libuosdevicea.c
-
-      runHook postUnpack
-    '';
-
-    buildPhase = ''
-      runHook preBuild
-
-      $CC -shared -fPIC -o libuosdevicea.so libuosdevicea.c
-
-      runHook postBuild
-    '';
-
-    installPhase = ''
-      runHook preInstall
-
-      mkdir -p $out/lib
-      cp libuosdevicea.so $out/lib/
-
-      runHook postInstall
-    '';
-
-    meta = with lib; {
-      license = licenses.gpl2Plus;
-    };
-  };
-
   wechat-uos-runtime = with xorg; [
     # Make sure our glibc without hardening gets picked up first
     (lib.hiPrio glibcWithoutHardening)
@@ -231,8 +152,6 @@ let
         };
       }.${stdenv.system} or (throw "${pname}-${version}: ${stdenv.system} is unsupported.");
 
-      inherit uosLicense;
-
       nativeBuildInputs = [ dpkg ];
 
       unpackPhase = ''
@@ -250,10 +169,6 @@ let
 
         cp -r wechat-uos/* $out
 
-        mkdir -pv $out/usr/lib/wechat-uos/license
-        ln -s ${uosLicenseUnzipped}/* $out/usr/lib/wechat-uos/license/
-        ln -s ${libuosdevicea}/lib/libuosdevicea.so $out/usr/lib/wechat-uos/license/
-
         runHook postInstall
       '';
 
