From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/40] nvc: depend on elfutils instead of unmaintained libelf (even on MacOS)
Date: Sat, 02 Dec 2023 01:51:59 +0000
Message-ID: <271568.patch.3bb7122e31cb@nixpkgs.nixlore.dev>
In-Reply-To: <271568@nixpkgs.nixlore.dev>
References: <271568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271568/commits/3bb7122e31cb94ef4f7457d02490a7970a6fe8d3
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See nixos/nixpkgs#271473
---
 .../science/electronics/nvc/default.nix            | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/science/electronics/nvc/default.nix b/pkgs/applications/science/electronics/nvc/default.nix
index dc4991bf480b..41357bf491e5 100644
--- a/pkgs/applications/science/electronics/nvc/default.nix
+++ b/pkgs/applications/science/electronics/nvc/default.nix
@@ -3,13 +3,12 @@
 , fetchFromGitHub
 , autoreconfHook
 , check
-, flex
-, pkg-config
-, which
 , elfutils
-, libelf
+, flex
 , libffi
 , llvm
+, pkg-config
+, which
 , zlib
 , zstd
 }:
@@ -34,14 +33,11 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
+    elfutils
     libffi
     llvm
     zlib
     zstd
-  ] ++ lib.optionals stdenv.isLinux [
-    elfutils
-  ] ++ lib.optionals (!stdenv.isLinux) [
-    libelf
   ];
 
   preConfigure = ''
@@ -52,9 +48,9 @@ stdenv.mkDerivation rec {
   configureScript = "../configure";
 
   configureFlags = [
-    "--enable-vhpi"
     "--disable-lto"
   ];
+  dontDisableStatic = true;
 
   doCheck = true;
 
