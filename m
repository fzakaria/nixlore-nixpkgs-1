From: "Bruno Rodrigues" <brodrigues@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] trying autopatchelfhook
Date: Fri, 16 Aug 2024 10:18:27 +0000
Message-ID: <335078.patch.389369d178f8@nixpkgs.nixlore.dev>
In-Reply-To: <335078@nixpkgs.nixlore.dev>
References: <335078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335078/commits/389369d178f8c23ad7b131b45cf762a4f8ebc26d
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/positron/package.nix | 27 +++++++++++++++++++++++++--
 1 file changed, 25 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/positron/package.nix b/pkgs/by-name/po/positron/package.nix
index 3d891f5f4811..3dec2b80b85d 100644
--- a/pkgs/by-name/po/positron/package.nix
+++ b/pkgs/by-name/po/positron/package.nix
@@ -1,8 +1,10 @@
 {
   stdenv,
   lib,
+  autoPatchelfHook,
   dpkg,
-  fetchurl,
+  pkgs,
+  fetchurl
 }:
 
 stdenv.mkDerivation rec {
@@ -21,7 +23,28 @@ stdenv.mkDerivation rec {
     hash = "sha256-8LckYQ++uv8fOHOBLaPAJfcJM0/Fc6YMKhAsXHFI/nY=";
   };
 
-  nativeBuildInputs = [ dpkg ];
+  buildInputs = with pkgs; [
+    stdenv.cc.cc
+    libkrb5 xorg.libX11
+    xorg.libxkbfile
+    xorg.libXcomposite
+    xorg.libXdamage
+    libxkbcommon
+    libdrm
+    gtk3
+    nss
+    mesa
+    alsa-lib
+    musl
+    expat
+    pango
+    cairo
+    openssl
+    xorg.libXfixes
+    xorg.libXrandr
+  ];
+
+  nativeBuildInputs = [ dpkg autoPatchelfHook ];
 
   unpackPhase = "
     runHook preUnpack
