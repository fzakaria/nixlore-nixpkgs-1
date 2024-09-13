From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] itstool: fix cross
Date: Fri, 13 Sep 2024 10:37:17 +0000
Message-ID: <341556.patch.e4145698be6a@nixpkgs.nixlore.dev>
In-Reply-To: <341556@nixpkgs.nixlore.dev>
References: <341556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341556/commits/e4145698be6abf5ac2d0c052da54a63ff7c20c4c
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes configure step `error: Python module libxml2 is needed to run this package`,
for e.g. nix build .#pkgsCross.aarch64-multiplatform.itstool.
---
 pkgs/development/tools/misc/itstool/default.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/misc/itstool/default.nix b/pkgs/development/tools/misc/itstool/default.nix
index c8889d33401b..b4775160e971 100644
--- a/pkgs/development/tools/misc/itstool/default.nix
+++ b/pkgs/development/tools/misc/itstool/default.nix
@@ -1,6 +1,7 @@
 { stdenv
 , lib
 , fetchurl
+, buildPackages
 , python3
 }:
 
@@ -16,15 +17,11 @@ stdenv.mkDerivation rec {
   strictDeps = true;
 
   nativeBuildInputs = [
-    python3
+    buildPackages.python3
+    buildPackages.python3.pkgs.libxml2
     python3.pkgs.wrapPython
   ];
 
-  buildInputs = [
-    python3
-    python3.pkgs.libxml2
-  ];
-
   pythonPath = [
     python3.pkgs.libxml2
   ];
