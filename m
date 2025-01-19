From: "hexclover" <47456195+hexclover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kdocker: 5.4 -> 6.2 (#374966)
Date: Sun, 19 Jan 2025 08:26:43 +0000
Message-ID: <374973.patch.b16f9da3b2da@nixpkgs.nixlore.dev>
In-Reply-To: <374973@nixpkgs.nixlore.dev>
References: <374973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374973/commits/b16f9da3b2daf09b59ec0305290fda4092024ae0
X-GitHub-Login: hexclover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kd/kdocker/package.nix | 35 +++++++++--------------------
 1 file changed, 11 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/kd/kdocker/package.nix b/pkgs/by-name/kd/kdocker/package.nix
index 01c3b246f91f..b02db7ebe101 100644
--- a/pkgs/by-name/kd/kdocker/package.nix
+++ b/pkgs/by-name/kd/kdocker/package.nix
@@ -2,49 +2,36 @@
   stdenv,
   lib,
   fetchFromGitHub,
-  qmake,
-  wrapQtAppsHook,
+  cmake,
   libX11,
-  libXmu,
-  libXpm,
-  qtbase,
-  qtx11extras,
+  libxcb,
+  perl, # For pod2man
+  qt6,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "kdocker";
-  version = "5.4";
+  version = "6.2";
 
   src = fetchFromGitHub {
     owner = "user-none";
     repo = "KDocker";
     rev = "${finalAttrs.version}";
-    hash = "sha256-CTz2M9nv5Rf1amnSpLiIUZLH9Q3te6ZyFNUzSGHdYJc=";
+    hash = "sha256-ckTi/w2Yynsl3aJzV9Uxfc7WxJtcCt44glJyqEEZrig=";
   };
 
   nativeBuildInputs = [
-    qmake
-    wrapQtAppsHook
+    cmake
+    perl
+    qt6.wrapQtAppsHook
   ];
 
   buildInputs = [
     libX11
-    libXmu
-    libXpm
-    qtbase
-    qtx11extras
+    libxcb
+    qt6.qtbase
   ];
 
-  prePatch = ''
-    for h in Xatom Xlib Xmu; do
-      sed -i "s|#include <$h|#include <X11/$h|" src/xlibutil.h src/{kdocker,scanner,trayitem,trayitemmanager}.cpp
-    done
-    for t in target icons desktop appdata; do
-      sed -i "s|$t.path = /usr|$t.path = $out|" kdocker.pro
-    done
-    sed -i "s|/etc/bash_completion.d|$out/share/bash-completion/completions|" kdocker.pro
-  '';
-
   meta = with lib; {
     description = "Dock any application into the system tray";
     homepage = "https://github.com/user-none/KDocker";
