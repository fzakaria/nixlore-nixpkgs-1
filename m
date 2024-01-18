From: "Isidor Zeuner" <nix@quidecco.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vkeybd: fix ALSA plugins load path
Date: Thu, 18 Jan 2024 06:26:00 +0000
Message-ID: <281694.patch.957bc366fc9b@nixpkgs.nixlore.dev>
In-Reply-To: <281694@nixpkgs.nixlore.dev>
References: <281694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281694/commits/957bc366fc9bbc7f73b2e8285aed4e24443c1412
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/vkeybd/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/vkeybd/default.nix b/pkgs/applications/audio/vkeybd/default.nix
index 642a75f71f2f..afa8e41476eb 100644
--- a/pkgs/applications/audio/vkeybd/default.nix
+++ b/pkgs/applications/audio/vkeybd/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, alsa-lib, libX11, makeWrapper, tcl, tk }:
+{ lib, stdenv, fetchurl, alsa-lib-with-plugins, libX11, tcl, tk }:
 
 stdenv.mkDerivation  rec {
   pname = "vkeybd";
@@ -9,8 +9,7 @@ stdenv.mkDerivation  rec {
     sha256 = "0107b5j1gf7dwp7qb4w2snj4bqiyps53d66qzl2rwj4jfpakws5a";
   };
 
-  nativeBuildInputs = [ makeWrapper ];
-  buildInputs = [ alsa-lib libX11 tcl tk ];
+  buildInputs = [ alsa-lib-with-plugins libX11 tcl tk ];
 
   configurePhase = ''
     mkdir -p $out/bin
