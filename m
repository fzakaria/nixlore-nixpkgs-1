From: "HurricanePootis" <HurricanePootis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] vpkedit: format with nixfmt
Date: Sun, 14 Jul 2024 03:32:17 +0000
Message-ID: <326999.patch.729d5b08fd3c@nixpkgs.nixlore.dev>
In-Reply-To: <326999@nixpkgs.nixlore.dev>
References: <326999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326999/commits/729d5b08fd3ca3065ecf76e93a2a776bfe0562b5
X-GitHub-Login: HurricanePootis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vp/vpkedit/package.nix | 47 +++++++----------------------
 1 file changed, 11 insertions(+), 36 deletions(-)

diff --git a/pkgs/by-name/vp/vpkedit/package.nix b/pkgs/by-name/vp/vpkedit/package.nix
index 1de4efc664f3..00b21b91e9f5 100644
--- a/pkgs/by-name/vp/vpkedit/package.nix
+++ b/pkgs/by-name/vp/vpkedit/package.nix
@@ -1,15 +1,5 @@
-{
-  lib,
-  stdenv,
-  cmake,
-  fetchFromGitHub,
-  makeWrapper,
-  qt6,
-  cryptopp,
-  minizip-ng,
-  pkg-config,
-  rapidjson,
-}:
+{ lib, stdenv, cmake, fetchFromGitHub, makeWrapper, qt6, cryptopp, minizip-ng
+, pkg-config, rapidjson, }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "vpkedit";
   version = "4.2.2";
@@ -25,38 +15,23 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [ "-DVPKEDIT_BUILD_LIBC=OFF" ];
   patches = [ ./pkg-config.diff ./install.diff ./desktop.diff ];
 
-  buildInputs =
-    with qt6;
-    [
-      qtbase
-      qttools
-    ]
-    ++ [
-      cryptopp
-      minizip-ng
-      pkg-config
-      rapidjson
-    ];
+  buildInputs = with qt6;
+    [ qtbase qttools ] ++ [ cryptopp minizip-ng pkg-config rapidjson ];
 
-  nativeBuildInputs = [
-    makeWrapper
-    qt6.wrapQtAppsHook
-    cmake
-  ];
+  nativeBuildInputs = [ makeWrapper qt6.wrapQtAppsHook cmake ];
 
   postInstall = ''
-  mkdir "$out/bin"
-  ln -s "$out/lib/vpkedit/vpkedit" "$out/bin/vpkedit"
-  ln -s "$out/lib/vpkedit/vpkeditcli" "$out/bin/vpkeditcli"
+    mkdir "$out/bin"
+    ln -s "$out/lib/vpkedit/vpkedit" "$out/bin/vpkedit"
+    ln -s "$out/lib/vpkedit/vpkeditcli" "$out/bin/vpkeditcli"
   '';
 
   meta = {
-    description = "A CLI/GUI tool to create, read, and write several pack file formats.";
+    description =
+      "A CLI/GUI tool to create, read, and write several pack file formats.";
     license = lib.licenses.mit;
     homepage = "https://github.com/craftablescience/VPKEdit/";
     mainProgram = "vpkedit";
-    maintainers = with lib.maintainers; [
-      hurricanepootis
-    ];
+    maintainers = with lib.maintainers; [ hurricanepootis ];
   };
 })
