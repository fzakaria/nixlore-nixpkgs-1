From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] folly: Fix build with glog >= 0.7.0
Date: Sat, 17 Feb 2024 20:39:49 +0000
Message-ID: <289608.patch.98961be35d6e@nixpkgs.nixlore.dev>
In-Reply-To: <289608@nixpkgs.nixlore.dev>
References: <289608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289608/commits/98961be35d6ec121c487afd445f527de66712fec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/folly/default.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/development/libraries/folly/default.nix b/pkgs/development/libraries/folly/default.nix
index 171b81af8365..009572e76520 100644
--- a/pkgs/development/libraries/folly/default.nix
+++ b/pkgs/development/libraries/folly/default.nix
@@ -2,6 +2,7 @@
 , stdenv
 , overrideSDK
 , fetchFromGitHub
+, fetchpatch
 , boost
 , cmake
 , double-conversion
@@ -36,6 +37,21 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-INvWTw27fmVbKQIT9ebdRGMCOIzpc/NepRN2EnKLJx0=";
   };
 
+  patches = [
+    # Fix incorrect include of glog >= 0.7.0, see https://github.com/facebook/folly/issues/2171
+    (fetchpatch {
+      name = "folly-fix-cmake-find-glog.patch";
+      url = "https://aur.archlinux.org/cgit/aur.git/plain/fix-cmake-find-glog.patch?h=folly&id=4b68f47338d4b20111e3ffa1291433120bb899f0";
+      hash = "sha256-QGNpS5UNEm+0PW9+agwUVILzpK9t020KXDGyP03OAwE=";
+    })
+    # Fix missing includes with glog >= 0.7.0, see https://github.com/facebook/folly/pull/2245
+    (fetchpatch {
+      name = "folly-symbolizer-Fix-missing-unistd-h-include.patch";
+      url = "https://github.com/facebook/folly/commit/f64cfb8aca569c1259c1e202861281b4704565c6.patch";
+      hash = "sha256-j1uV0JDFsMReCG7XVVADwW1f/2PICYzqdyfEjP314Dg=";
+    })
+  ];
+
   nativeBuildInputs = [
     cmake
     pkg-config
