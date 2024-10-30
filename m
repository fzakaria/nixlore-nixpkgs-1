From: =?utf-8?b?6LCi6Ie06YKmIChYSUUgWmhpYmFuZyk=?= <Yeking@Red54.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ndppd: 0.2.5 -> 0.2.5.43
Date: Wed, 30 Oct 2024 02:36:30 +0000
Message-ID: <352258.patch.5168f21333ec@nixpkgs.nixlore.dev>
In-Reply-To: <352258@nixpkgs.nixlore.dev>
References: <352258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352258/commits/5168f21333ecda978781bf284adb2cffda2fff77
X-GitHub-Login: Red54
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: 谢致邦 (XIE Zhibang) <Yeking@Red54.com>
---
 pkgs/by-name/nd/ndppd/package.nix | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/nd/ndppd/package.nix b/pkgs/by-name/nd/ndppd/package.nix
index 65b5ee1269ee..d119e12a88b0 100644
--- a/pkgs/by-name/nd/ndppd/package.nix
+++ b/pkgs/by-name/nd/ndppd/package.nix
@@ -1,24 +1,21 @@
-{ lib, stdenv, fetchFromGitHub, gzip, nixosTests }:
+{ lib, stdenv, fetchurl, nixosTests }:
 
 stdenv.mkDerivation rec {
   pname = "ndppd";
-  version = "0.2.5";
+  version = "0.2.5.43";
 
-  src = fetchFromGitHub {
-    owner = "DanielAdolfsson";
-    repo = "ndppd";
-    rev = version;
-    sha256 = "0niri5q9qyyyw5lmjpxk19pv3v4srjvmvyd5k6ks99mvqczjx9c0";
+  src = fetchurl {
+    url = "https://api.opensuse.org/public/source/network/ndppd/ndppd-${version}.tar.xz";
+    hash = "sha256-KhU5WefVaWfHM62zY3m7VryLeN9g2u8vCqyqkVM5jRs";
   };
 
-  nativeBuildInputs = [ gzip ];
-
   makeFlags = [
     "PREFIX=$(out)"
   ];
 
   preConfigure = ''
-    substituteInPlace Makefile --replace /bin/gzip gzip
+    substituteInPlace Makefile --replace-fail /bin/gzip gzip
+    substituteInPlace src/ndppd.h --replace-fail "0.2.4" "${version}"
   '';
 
   postInstall = ''
