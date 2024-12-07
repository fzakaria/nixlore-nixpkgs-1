From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] broot: Darwin cleanups
Date: Sat, 07 Dec 2024 15:06:50 +0000
Message-ID: <362840.patch.a5296093431a@nixpkgs.nixlore.dev>
In-Reply-To: <362840@nixpkgs.nixlore.dev>
References: <362840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362840/commits/a5296093431a70c188f22b47f245a0bbaae1828f
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

About withClipboard: the feature both compiles and works perfectly on Darwin now.
---
 pkgs/tools/misc/broot/default.nix | 12 ++++--------
 pkgs/top-level/all-packages.nix   |  4 +---
 2 files changed, 5 insertions(+), 11 deletions(-)

diff --git a/pkgs/tools/misc/broot/default.nix b/pkgs/tools/misc/broot/default.nix
index 38fc65a74d6c..95d77405d6e4 100644
--- a/pkgs/tools/misc/broot/default.nix
+++ b/pkgs/tools/misc/broot/default.nix
@@ -7,13 +7,10 @@
 , pkg-config
 , libgit2
 , oniguruma
-, libiconv
-, Foundation
-, Security
 , xorg
 , zlib
 , buildPackages
-, withClipboard ? !stdenv.hostPlatform.isDarwin
+, withClipboard ? true
 , withTrash ? !stdenv.hostPlatform.isDarwin
 }:
 
@@ -36,11 +33,10 @@ rustPlatform.buildRustPackage rec {
     pkg-config
   ];
 
-  buildInputs = [ libgit2 oniguruma xorg.libxcb ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    Foundation
-    libiconv
-    Security
+  buildInputs = [ libgit2 oniguruma ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
     zlib
+  ] ++ lib.optionals stdenv.hostPlatform.isLinux [
+    xorg.libxcb
   ];
 
   buildFeatures = lib.optionals withTrash [ "trash" ] ++ lib.optionals withClipboard [ "clipboard" ];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index eab95fa0321c..bdbb0607fd1a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2063,9 +2063,7 @@ with pkgs;
 
   brasero = callPackage ../tools/cd-dvd/brasero/wrapper.nix { };
 
-  broot = callPackage ../tools/misc/broot {
-    inherit (darwin.apple_sdk.frameworks) Foundation Security;
-  };
+  broot = callPackage ../tools/misc/broot { };
 
   ssdfs-utils = callPackage ../tools/filesystems/ssdfs-utils { };
 
