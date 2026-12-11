From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] bb: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 20:26:52 +0000
Message-ID: <601013.patch.1f86e0c0bec1@nixpkgs.nixlore.dev>
In-Reply-To: <601013@nixpkgs.nixlore.dev>
References: <601013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601013/commits/1f86e0c0bec17e1b5b06ca7e5bebd37574681961
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bb/bb/package.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/bb/bb/package.nix b/pkgs/by-name/bb/bb/package.nix
index d33c18283af6..a7028338f28e 100644
--- a/pkgs/by-name/bb/bb/package.nix
+++ b/pkgs/by-name/bb/bb/package.nix
@@ -25,7 +25,14 @@ stdenv.mkDerivation (finalAttrs: {
     ./included-files-updates.diff
   ];
 
-  nativeBuildInputs = [ autoreconfHook ];
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    autoreconfHook
+    aalib # AM_PATH_AALIB
+    libmikmod # AM_PATH_LIBMIKMOD
+  ];
 
   buildInputs = [
     aalib
@@ -36,6 +43,11 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
   ];
 
+  configureFlags = [
+    "AALIB_CONFIG=${lib.getExe' (lib.getDev aalib) "aalib-config"}"
+    "LIBMIKMOD_CONFIG=${lib.getExe' (lib.getDev libmikmod) "libmikmod-config"}"
+  ];
+
   # regparm attribute is not supported by clang
   postPatch = lib.optionalString stdenv.cc.isClang ''
     substituteInPlace config.h \
