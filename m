From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] folly: Fix build with glog >= 0.7.0
Date: Thu, 17 Oct 2024 02:35:43 +0000
Message-ID: <349183.patch.f21f0f6131fd@nixpkgs.nixlore.dev>
In-Reply-To: <349183@nixpkgs.nixlore.dev>
References: <349183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349183/commits/f21f0f6131fdd9660a8802f5adccbbc9341886e5
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/folly/default.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/development/libraries/folly/default.nix b/pkgs/development/libraries/folly/default.nix
index 8a601382f8ea..bb72dd2f3a9c 100644
--- a/pkgs/development/libraries/folly/default.nix
+++ b/pkgs/development/libraries/folly/default.nix
@@ -1,6 +1,7 @@
 { lib
 , stdenv
 , fetchFromGitHub
+, fetchpatch
 , boost
 , cmake
 , double-conversion
@@ -35,6 +36,21 @@ stdenv.mkDerivation rec {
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
