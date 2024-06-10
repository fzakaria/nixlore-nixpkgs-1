From: "Yingchi Long" <i@lyc.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] fixup common
Date: Mon, 10 Jun 2024 02:24:33 +0000
Message-ID: <318673.patch.4360f5e87fa2@nixpkgs.nixlore.dev>
In-Reply-To: <318673@nixpkgs.nixlore.dev>
References: <318673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318673/commits/4360f5e87fa2b72b2a5d299ebb0f56a23cf8adb9
X-GitHub-Login: inclyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/binary-generic.nix | 5 ++---
 pkgs/applications/editors/vscode/vscode.nix         | 4 ++--
 pkgs/applications/editors/vscode/vscodium.nix       | 5 ++---
 3 files changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/editors/vscode/binary-generic.nix b/pkgs/applications/editors/vscode/binary-generic.nix
index 79e13d624e3b..6203f250e67f 100644
--- a/pkgs/applications/editors/vscode/binary-generic.nix
+++ b/pkgs/applications/editors/vscode/binary-generic.nix
@@ -38,8 +38,7 @@
 , executableName
 , longName
 , shortName
-, desktopItem
-, urlHandlerDesktopItem
+, common
 , pname
 , updateScript
 , dontFixup ? false
@@ -124,7 +123,7 @@ in
     inherit rev vscodeServer;
   };
 
-  inherit desktopItem urlHandlerDesktopItem;
+  inherit (common) desktopItem urlHandlerDesktopItem;
 
   buildInputs = [ libsecret libXScrnSaver libxshmfence ]
     ++ lib.optionals (!stdenv.isDarwin) [ alsa-lib at-spi2-atk libkrb5 mesa nss nspr systemd xorg.libxkbfile ];
diff --git a/pkgs/applications/editors/vscode/vscode.nix b/pkgs/applications/editors/vscode/vscode.nix
index e58fa25d334f..133145547c5d 100644
--- a/pkgs/applications/editors/vscode/vscode.nix
+++ b/pkgs/applications/editors/vscode/vscode.nix
@@ -2,6 +2,7 @@
 , lib
 , callPackage
 , fetchurl
+, makeDesktopItem
 , nixosTests
 , srcOnly
 , isInsiders ? false
@@ -58,11 +59,10 @@ in
         executableName
         longName
         shortName
+        makeDesktopItem
         ;
     };
 
-    inherit (common) desktopItem urlHandlerDesktopItem;
-
     src = fetchurl {
       name = "VSCode_${version}_${plat}.${archive_fmt}";
       url = "https://update.code.visualstudio.com/${version}/${plat}/stable";
diff --git a/pkgs/applications/editors/vscode/vscodium.nix b/pkgs/applications/editors/vscode/vscodium.nix
index 7fc00b612702..2a0ed5f2753f 100644
--- a/pkgs/applications/editors/vscode/vscodium.nix
+++ b/pkgs/applications/editors/vscode/vscodium.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, callPackage, fetchurl, nixosTests, commandLineArgs ? "", useVSCodeRipgrep ? stdenv.isDarwin }:
+{ lib, stdenv, makeDesktopItem, callPackage, fetchurl, nixosTests, commandLineArgs ? "", useVSCodeRipgrep ? stdenv.isDarwin }:
 
 let
   inherit (stdenv.hostPlatform) system;
@@ -43,11 +43,10 @@ in
         executableName
         longName
         shortName
+        makeDesktopItem
         ;
     };
 
-    inherit (common) desktopItem urlHandlerDesktopItem;
-
     src = fetchurl {
       url = "https://github.com/VSCodium/vscodium/releases/download/${version}/VSCodium-${plat}-${version}.${archive_fmt}";
       inherit sha256;
