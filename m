From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] n2048: fix build
Date: Sun, 12 Jan 2025 10:10:59 +0000
Message-ID: <373141.patch.74da643a43f8@nixpkgs.nixlore.dev>
In-Reply-To: <373141@nixpkgs.nixlore.dev>
References: <373141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373141/commits/74da643a43f86e0c03d88616aa23f8f561e97e32
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/n2/n2048/package.nix | 27 +++++++++++++++++++--------
 1 file changed, 19 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/n2/n2048/package.nix b/pkgs/by-name/n2/n2048/package.nix
index 7b4c570a6fb5..e28b685d9f52 100644
--- a/pkgs/by-name/n2/n2048/package.nix
+++ b/pkgs/by-name/n2/n2048/package.nix
@@ -5,28 +5,39 @@
   ncurses,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "n2048";
   version = "0.1";
+
   src = fetchurl {
-    url = "http://www.dettus.net/n2048/n2048_v${version}.tar.gz";
-    sha256 = "184z2rr0rnj4p740qb4mzqr6kgd76ynb5gw9bj8hrfshcxdcg1kk";
+    url = "http://www.dettus.net/n2048/n2048_v${finalAttrs.version}.tar.gz";
+    hash = "sha256-c4bHWmdQuwyRXIm/sqw3p71pMv6VLAzIuUTaDHIWn6A=";
+  };
+
+  env = {
+    NIX_CFLAGS_COMPILE = toString [
+      "-Wno-error=implicit-function-declaration"
+    ];
   };
+
   buildInputs = [
     ncurses
   ];
+
   makeFlags = [
     "DESTDIR=$(out)"
   ];
+
   preInstall = ''
     mkdir -p "$out"/{share/man,bin}
   '';
-  meta = with lib; {
+
+  meta = {
     description = "Console implementation of 2048 game";
     mainProgram = "n2048";
-    license = licenses.bsd2;
-    maintainers = with maintainers; [ raskin ];
-    platforms = platforms.linux;
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ raskin ];
+    platforms = lib.platforms.linux;
     homepage = "http://www.dettus.net/n2048/";
   };
-}
+})
