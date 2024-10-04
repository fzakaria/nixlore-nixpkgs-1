From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/30] guile-json: refactor
Date: Fri, 04 Oct 2024 16:38:27 +0000
Message-ID: <346464.patch.86da39431c7e@nixpkgs.nixlore.dev>
In-Reply-To: <346464@nixpkgs.nixlore.dev>
References: <346464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346464/commits/86da39431c7e182fa288be3c31b6bbf60521cc47
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guile-json/package.nix | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/gu/guile-json/package.nix b/pkgs/by-name/gu/guile-json/package.nix
index cb34e22e6237..24da26256fa2 100644
--- a/pkgs/by-name/gu/guile-json/package.nix
+++ b/pkgs/by-name/gu/guile-json/package.nix
@@ -1,9 +1,10 @@
-{ lib
-, stdenv
-, fetchurl
-, guile
-, texinfo
-, pkg-config
+{
+  lib,
+  stdenv,
+  fetchurl,
+  guile,
+  texinfo,
+  pkg-config,
 }:
 
 stdenv.mkDerivation rec {
@@ -17,11 +18,11 @@ stdenv.mkDerivation rec {
 
   strictDeps = true;
   nativeBuildInputs = [
-    guile pkg-config texinfo
-  ];
-  buildInputs = [
     guile
+    pkg-config
+    texinfo
   ];
+  buildInputs = [ guile ];
   doCheck = true;
   makeFlags = [ "GUILE_AUTO_COMPILE=0" ];
 
