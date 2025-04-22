From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] mlv-app: add missing ffmpeg dep
Date: Tue, 22 Apr 2025 03:15:17 +0000
Message-ID: <400723.patch.8c62924fc60e@nixpkgs.nixlore.dev>
In-Reply-To: <400723@nixpkgs.nixlore.dev>
References: <400723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400723/commits/8c62924fc60e38824e05df810be8188dee736a9f
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ml/mlv-app/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ml/mlv-app/package.nix b/pkgs/by-name/ml/mlv-app/package.nix
index 609066e0927a..390521b5fa92 100644
--- a/pkgs/by-name/ml/mlv-app/package.nix
+++ b/pkgs/by-name/ml/mlv-app/package.nix
@@ -5,6 +5,7 @@
   fetchpatch,
   libsForQt5,
   writableTmpDirAsHomeHook,
+  ffmpeg-headless,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -25,6 +26,11 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  postPatch = ''
+    substituteInPlace platform/qt/MainWindow.cpp \
+      --replace-fail '"ffmpeg"' '"${lib.getExe ffmpeg-headless}"'
+  '';
+
   qmakeFlags = [ "MLVApp.pro" ];
 
   preConfigure = ''
