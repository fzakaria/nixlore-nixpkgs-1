From: "Mephist0phel3s" <alaskandrifter49@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] trying new shit
Date: Sat, 11 Jan 2025 17:30:29 +0000
Message-ID: <372991.patch.e12951797ccd@nixpkgs.nixlore.dev>
In-Reply-To: <372991@nixpkgs.nixlore.dev>
References: <372991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372991/commits/e12951797ccde40bde815fc8358d54ff1521b8a3
X-GitHub-Login: Mephist0phel3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/WarThunder/default.nix | 39 ++++++++++++++++---------------
 1 file changed, 20 insertions(+), 19 deletions(-)

diff --git a/pkgs/games/WarThunder/default.nix b/pkgs/games/WarThunder/default.nix
index 657f87613d2e..2df1dca17f55 100644
--- a/pkgs/games/WarThunder/default.nix
+++ b/pkgs/games/WarThunder/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchurl, patchelf, makeWrapper, writeShellScript, makeDesktopItem, gtk3, glib, xorg, remarkable2-toolchain, bash }:
+{ stdenv, lib, fetchurl, patchelf, makeWrapper, writeShellScript, makeDesktopItem, gtk3, glib, xorg, remarkable2-toolchain, bash, autoPatchelfHook }:
 
 let
   acesx86_64 = writeShellScript  "acesx86_64" ''
@@ -59,24 +59,25 @@ stdenv.mkDerivation rec {
   unpackPhase = false;
   dontConfigure = true;
   dontBuild = true;
-
-  patchPhase = let
-    pkgs = import <nixpkgs> {};
-    libPath = lib.makeLibraryPath [ stdenv.cc.cc stdenv.cc.cc.lib remarkable2-toolchain glib glibc gtk3 xorg.libX11 xorg.libXrandr];
-  in ''
-    echo "DEBUG::: Running patchelf to link binaries"
-    patchelf \
-      --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
-      --set-rpath ${libPath} launcher
-    patchelf \
-      --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
-      --set-rpath ${libPath} bpreport
-    patchelf \
-      --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
-      --set-rpath ${libPath} gaijin_selfupdater
-    mkdir -p $out/${pname}-${version}
-    echo "DEBUG::: Done, proceeding."
-  '';
+  buildInputs = [ autoPatchelfHook ];
+
+#  patchPhase = let
+#    pkgs = import <nixpkgs> {};
+#    libPath = lib.makeLibraryPath [ stdenv.cc.cc stdenv.cc.cc.lib remarkable2-#toolchain glib gtk3 xorg.libX11 xorg.libXrandr];
+#  in ''
+#    echo "DEBUG::: Running patchelf to link binaries"
+#    patchelf \
+#      --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
+#      --set-rpath ${libPath} launcher
+#    patchelf \
+#      --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
+#      --set-rpath ${libPath} bpreport
+#    patchelf \
+#      --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
+#      --set-rpath ${libPath} gaijin_selfupdater
+#    mkdir -p $out/${pname}-${version}
+#    echo "DEBUG::: Done, proceeding."
+#  '';
 
   installPhase = ''
   runHook preInstall
