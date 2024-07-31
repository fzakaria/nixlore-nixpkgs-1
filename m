From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] radvd: 2.19 -> 2.20_rc1
Date: Wed, 31 Jul 2024 16:12:48 +0000
Message-ID: <331328.patch.0042324cf361@nixpkgs.nixlore.dev>
In-Reply-To: <331328@nixpkgs.nixlore.dev>
References: <331328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331328/commits/0042324cf3612e99aa8ce8bc1297b4d0f3ddb0d2
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/radvd-project/radvd/blob/refs/tags/v2.20_rc1/CHANGES
---
 pkgs/tools/networking/radvd/default.nix | 54 +++++++++++++++++++------
 1 file changed, 42 insertions(+), 12 deletions(-)

diff --git a/pkgs/tools/networking/radvd/default.nix b/pkgs/tools/networking/radvd/default.nix
index de8b9a0a4f1e..333bf0c0e3c8 100644
--- a/pkgs/tools/networking/radvd/default.nix
+++ b/pkgs/tools/networking/radvd/default.nix
@@ -1,27 +1,57 @@
-{ lib, stdenv, fetchurl, pkg-config, libdaemon, bison, flex, check }:
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  pkg-config,
+  libbsd,
+  libdaemon,
+  bison,
+  flex,
+  check,
+  nixosTests,
+}:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "radvd";
-  version = "2.19";
+  version = "2.20_rc1";
 
-  src = fetchurl {
-    url = "http://www.litech.org/radvd/dist/${pname}-${version}.tar.xz";
-    sha256 = "0h722f17h7cra1sjgrxhrrvx54mm47fs039909yhbabigxch8kjn";
+  src = fetchFromGitHub {
+    owner = "radvd-project";
+    repo = "radvd";
+    rev = "refs/tags/v${finalAttrs.version}";
+    hash = "sha256-+cZn4pE4hBZDckfcQJzYdZxHkexWl/AmufCN5BiwWwA=";
   };
 
-  nativeBuildInputs = [ pkg-config bison flex check ];
-  buildInputs = [ libdaemon ];
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+    bison
+    flex
+    check
+  ];
 
-  # Needed for cross-compilation
-  makeFlags = [
-    "AR=${stdenv.cc.targetPrefix}ar"
+  buildInputs = [
+    libdaemon
+    libbsd
   ];
 
+  # Needed for cross-compilation
+  makeFlags = [ "AR=${stdenv.cc.targetPrefix}ar" ];
+
+  passthru.tests = {
+    inherit (nixosTests) connman ipv6 systemd-networkd-ipv6-prefix-delegation;
+    privacy_scripted = nixosTests.networking.scripted.privacy;
+    privacy_networkd = nixosTests.networking.networkd.privacy;
+  };
+
   meta = with lib; {
     homepage = "http://www.litech.org/radvd/";
+    changelog = "https://github.com/radvd-project/radvd/blob/${finalAttrs.src.rev}/CHANGES";
     description = "IPv6 Router Advertisement Daemon";
+    downloadPage = "https://github.com/radvd-project/radvd";
     platforms = platforms.linux;
     license = licenses.bsdOriginal;
     maintainers = with maintainers; [ fpletz ];
   };
-}
+})
