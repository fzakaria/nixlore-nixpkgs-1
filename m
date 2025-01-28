From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] screen: fix cross build
Date: Tue, 28 Jan 2025 22:02:24 +0000
Message-ID: <377630.patch.bbfad8687288@nixpkgs.nixlore.dev>
In-Reply-To: <377630@nixpkgs.nixlore.dev>
References: <377630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377630/commits/bbfad86872880c722011bd2ea04a71ecd8ef633e
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/screen/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/tools/misc/screen/default.nix b/pkgs/tools/misc/screen/default.nix
index 45319b2b79a6..3753530651f1 100644
--- a/pkgs/tools/misc/screen/default.nix
+++ b/pkgs/tools/misc/screen/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  fetchpatch,
   autoreconfHook,
   ncurses,
   libxcrypt,
@@ -37,6 +38,14 @@ stdenv.mkDerivation rec {
     ++ lib.optional stdenv.hostPlatform.isLinux pam
     ++ lib.optional stdenv.hostPlatform.isDarwin utmp;
 
+  patches = [
+    # fixes cross build
+    (fetchpatch {
+      url = "https://git.openwrt.org/?p=feed/packages.git;a=blob_plain;f=utils/screen/patches/010-ptyh.patch;hb=4df02492c2770d085e81bbd6ae200581a0b339c9";
+      hash = "sha256-pDlSGKQYGz0lSXzgqFmGLxFf6XnShzI2Vg0VLMy354M=";
+    })
+  ];
+
   doCheck = true;
 
   meta = with lib; {
