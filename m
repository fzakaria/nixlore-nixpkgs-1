From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stm8flash: fix cross compilation
Date: Mon, 28 Oct 2024 14:26:25 +0000
Message-ID: <351900.patch.ebdcc360f527@nixpkgs.nixlore.dev>
In-Reply-To: <351900@nixpkgs.nixlore.dev>
References: <351900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351900/commits/ebdcc360f527e3807e9a291434e3fdfaa1da6bce
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stm8flash/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stm8flash/package.nix b/pkgs/by-name/st/stm8flash/package.nix
index a34be169816d..ee049d3758a2 100644
--- a/pkgs/by-name/st/stm8flash/package.nix
+++ b/pkgs/by-name/st/stm8flash/package.nix
@@ -1,6 +1,6 @@
 { lib, stdenv, fetchFromGitHub, libusb1, pkg-config }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "stm8flash";
   version = "2022-03-27";
 
@@ -17,8 +17,13 @@ stdenv.mkDerivation rec {
   # NOTE: _FORTIFY_SOURCE requires compiling with optimization (-O)
   env.NIX_CFLAGS_COMPILE = "-O";
 
-  preBuild = ''
-    export DESTDIR=$out;
+  makeFlags = [
+    "DESTDIR=${placeholder "out"}"
+  ];
+
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace 'pkg-config' '$(PKG_CONFIG)'
   '';
 
   nativeBuildInputs = [ pkg-config ];
