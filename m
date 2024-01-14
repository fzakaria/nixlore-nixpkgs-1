From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mpc-qt: reformat
Date: Sun, 14 Jan 2024 14:35:19 +0000
Message-ID: <280943.patch.a8a4e0e83b48@nixpkgs.nixlore.dev>
In-Reply-To: <280943@nixpkgs.nixlore.dev>
References: <280943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280943/commits/a8a4e0e83b48a1d93ce35c36362c6eced77d3dca
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mpc-qt/default.nix | 26 ++++++++++++++++++----
 1 file changed, 22 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/video/mpc-qt/default.nix b/pkgs/applications/video/mpc-qt/default.nix
index 73fab758d75e..c9ac696e1971 100644
--- a/pkgs/applications/video/mpc-qt/default.nix
+++ b/pkgs/applications/video/mpc-qt/default.nix
@@ -1,4 +1,13 @@
-{ lib, stdenv, mkDerivation, fetchFromGitHub, pkg-config, qmake, qtx11extras, qttools, mpv }:
+{ lib
+, stdenv
+, mkDerivation
+, fetchFromGitHub
+, pkg-config
+, qmake
+, qtx11extras
+, qttools
+, mpv
+}:
 
 mkDerivation rec {
   pname = "mpc-qt";
@@ -11,11 +20,20 @@ mkDerivation rec {
     sha256 = "sha256-b8efsdWWpwoaiX+oQhHK15KxD6JpvPhESTxCR2kS7Mk=";
   };
 
-  nativeBuildInputs = [ pkg-config qmake qttools ];
+  nativeBuildInputs = [
+    pkg-config
+    qmake
+    qttools
+  ];
 
-  buildInputs = [ mpv qtx11extras ];
+  buildInputs = [
+    mpv
+    qtx11extras
+  ];
 
-  qmakeFlags = [ "QMAKE_LUPDATE=${qttools.dev}/bin/lupdate" ];
+  qmakeFlags = [
+    "QMAKE_LUPDATE=${qttools.dev}/bin/lupdate"
+  ];
 
   meta = with lib; {
     description = "Media Player Classic Qute Theater";
