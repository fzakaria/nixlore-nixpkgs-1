From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdf-sign: 0-unstable-2023-08-08 -> 0-unstable-2024-07-16
Date: Sat, 03 Aug 2024 07:50:39 +0000
Message-ID: <331939.patch.23aa9f6c5e71@nixpkgs.nixlore.dev>
In-Reply-To: <331939@nixpkgs.nixlore.dev>
References: <331939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331939/commits/23aa9f6c5e71d37ba8029320e33d3c4b6e3c1769
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdf-sign/package.nix | 40 ++++++++++++++++------------
 1 file changed, 23 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/pd/pdf-sign/package.nix b/pkgs/by-name/pd/pdf-sign/package.nix
index 9ec4f32ec4c4..f226c2cb315f 100644
--- a/pkgs/by-name/pd/pdf-sign/package.nix
+++ b/pkgs/by-name/pd/pdf-sign/package.nix
@@ -1,27 +1,33 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-
-, python3
-, ghostscript
-, pdftk
-, poppler_utils
-, makeBinaryWrapper
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+
+  python3,
+  ghostscript,
+  qpdf,
+  poppler_utils,
+  makeBinaryWrapper,
 }:
 
 let
   python = python3.withPackages (ps: with ps; [ tkinter ]);
-  binPath = lib.makeBinPath [ ghostscript pdftk poppler_utils ];
+
+  binPath = lib.makeBinPath [
+    ghostscript
+    qpdf
+    poppler_utils
+  ];
 in
 stdenv.mkDerivation {
   pname = "pdf-sign";
-  version = "0-unstable-2023-08-08";
+  version = "0-unstable-2024-07-16";
 
   src = fetchFromGitHub {
     owner = "svenssonaxel";
     repo = "pdf-sign";
-    rev = "98742c6b12ebe2ca3ba375c695f43b52fe38b362";
-    hash = "sha256-5GRk0T1iLqmvWI8zvZE3OWEHPS0/zN/Ie9brjZiFpqc=";
+    rev = "6c373e3df2ac53af74ea84c3b5f299b13d7dae9c";
+    hash = "sha256-yx1ff1JMTydCd5sCIoiT30zRwxNEwFbgEM9++nkJKY4=";
   };
 
   nativeBuildInputs = [ makeBinaryWrapper ];
@@ -31,9 +37,10 @@ stdenv.mkDerivation {
   installPhase = ''
     runHook preInstall
 
-    install -Dm755 pdf-sign pdf-create-empty -t $out/bin
-    wrapProgram $out/bin/pdf-sign --prefix PATH : ${binPath}
-    wrapProgram $out/bin/pdf-create-empty --prefix PATH : ${binPath}
+    for exe in "pdf-sign" "pdf-create-empty" "pdf-from-text"; do
+      install -Dm755 $exe -t $out/bin
+      wrapProgram $out/bin/$exe --prefix PATH : ${binPath}
+    done
 
     runHook postInstall
   '';
@@ -47,4 +54,3 @@ stdenv.mkDerivation {
     platforms = lib.platforms.unix;
   };
 }
-
