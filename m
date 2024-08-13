From: "tahanonu" <tochipreciousahan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thc-hydra: refactor to include xhydra
Date: Tue, 13 Aug 2024 06:17:18 +0000
Message-ID: <334316.patch.92ed191a64aa@nixpkgs.nixlore.dev>
In-Reply-To: <334316@nixpkgs.nixlore.dev>
References: <334316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334316/commits/92ed191a64aab5e591b89f8d21ea1aeaaeb150ad
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/thc-hydra/default.nix | 61 +++++++++++++++++------
 1 file changed, 45 insertions(+), 16 deletions(-)

diff --git a/pkgs/tools/security/thc-hydra/default.nix b/pkgs/tools/security/thc-hydra/default.nix
index 6d366fd3e80b..8f973e827eac 100644
--- a/pkgs/tools/security/thc-hydra/default.nix
+++ b/pkgs/tools/security/thc-hydra/default.nix
@@ -1,5 +1,19 @@
-{ stdenv, lib, fetchFromGitHub, zlib, openssl, ncurses, libidn, pcre, libssh, libmysqlclient, postgresql
-, withGUI ? false, makeWrapper, pkg-config, gtk2 }:
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  zlib,
+  openssl,
+  ncurses,
+  libidn,
+  pcre,
+  libssh,
+  libmysqlclient,
+  postgresql,
+  makeWrapper,
+  pkg-config,
+  gtk2,
+}:
 
 stdenv.mkDerivation rec {
   pname = "thc-hydra";
@@ -12,30 +26,45 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-gdMxdFrBGVHA1ZBNFW89PBXwACnXTGJ/e/Z5+xVV5F0=";
   };
 
-  postPatch = let
-    makeDirs = output: subDir: lib.concatStringsSep " " (map (path: lib.getOutput output path + "/" + subDir) buildInputs);
-  in ''
-    substituteInPlace configure \
-      --replace '$LIBDIRS' "${makeDirs "lib" "lib"}" \
-      --replace '$INCDIRS' "${makeDirs "dev" "include"}" \
-      --replace "/usr/include/math.h" "${lib.getDev stdenv.cc.libc}/include/math.h" \
-      --replace "libcurses.so" "libncurses.so" \
-      --replace "-lcurses" "-lncurses"
-  '';
+  postPatch =
+    let
+      makeDirs =
+        output: subDir:
+        lib.concatStringsSep " " (map (path: lib.getOutput output path + "/" + subDir) buildInputs);
+    in
+    ''
+      substituteInPlace configure \
+        --replace '$LIBDIRS' "${makeDirs "lib" "lib"}" \
+        --replace '$INCDIRS' "${makeDirs "dev" "include"}" \
+        --replace "/usr/include/math.h" "${lib.getDev stdenv.cc.libc}/include/math.h" \
+        --replace "libcurses.so" "libncurses.so" \
+        --replace "-lcurses" "-lncurses"
+    '';
 
   env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.isDarwin "-Wno-undef-prefix";
 
-  nativeBuildInputs = lib.optionals withGUI [ pkg-config makeWrapper ];
+  nativeBuildInputs = [
+    pkg-config
+    makeWrapper
+  ];
 
   buildInputs = [
-    zlib openssl ncurses libidn pcre libssh libmysqlclient postgresql
-  ] ++ lib.optional withGUI gtk2;
+    zlib
+    openssl
+    ncurses
+    libidn
+    pcre
+    libssh
+    libmysqlclient
+    postgresql
+    gtk2
+  ];
 
   enableParallelBuilding = true;
 
   DATADIR = "/share/${pname}";
 
-  postInstall = lib.optionalString withGUI ''
+  postInstall = ''
     wrapProgram $out/bin/xhydra \
       --add-flags --hydra-path --add-flags "$out/bin/hydra"
   '';
