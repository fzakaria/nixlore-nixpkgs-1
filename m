From: "kilianar" <mail@kilianar.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stellarium: make qtwebengine optional
Date: Fri, 18 Oct 2024 09:48:51 +0000
Message-ID: <349497.patch.548b5cde6cf3@nixpkgs.nixlore.dev>
In-Reply-To: <349497@nixpkgs.nixlore.dev>
References: <349497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349497/commits/548b5cde6cf3290b1483c4b3a76bd1b924dad80b
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enable it by default on platforms where `qtwebengine` is supported.
---
 pkgs/by-name/st/stellarium/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/stellarium/package.nix b/pkgs/by-name/st/stellarium/package.nix
index 28b977fc7117..0e693f0bbcfb 100644
--- a/pkgs/by-name/st/stellarium/package.nix
+++ b/pkgs/by-name/st/stellarium/package.nix
@@ -17,6 +17,7 @@
   xvfb-run,
   gitUpdater,
   md4c,
+  withQtWebEngine ? lib.meta.availableOn stdenv.hostPlatform qt6.qtwebengine,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -59,7 +60,6 @@ stdenv.mkDerivation (finalAttrs: {
     qt6.qtpositioning
     qt6.qtmultimedia
     qt6.qtserialport
-    qt6.qtwebengine
     calcmysky
     qt6Packages.qxlsx
     indilib
@@ -70,6 +70,9 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     qt6.qtwayland
+  ]
+  ++ lib.optionals withQtWebEngine [
+    qt6.qtwebengine
   ];
 
   preConfigure = ''
