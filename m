From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quickjs: fix cross-compilation
Date: Sun, 23 Jun 2024 16:04:30 +0000
Message-ID: <321993.patch.3b70da0f64d0@nixpkgs.nixlore.dev>
In-Reply-To: <321993@nixpkgs.nixlore.dev>
References: <321993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321993/commits/3b70da0f64d0c675334b0373f6a98c2791f916e1
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/quickjs/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/quickjs/default.nix b/pkgs/development/interpreters/quickjs/default.nix
index 447f486a0914..c6925a8be97b 100644
--- a/pkgs/development/interpreters/quickjs/default.nix
+++ b/pkgs/development/interpreters/quickjs/default.nix
@@ -2,8 +2,11 @@
 , stdenv
 , fetchurl
 , texinfo
+, buildPackages
 }:
-
+let
+  isCross = !stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+in
 stdenv.mkDerivation rec {
   pname = "quickjs";
   version = "2024-01-13";
@@ -17,7 +20,9 @@ stdenv.mkDerivation rec {
     substituteInPlace Makefile --replace "CONFIG_LTO=y" ""
   '';
 
-  makeFlags = [ "PREFIX=${placeholder "out"}" ];
+  depsBuildBuild = lib.optional isCross buildPackages.stdenv.cc;
+
+  makeFlags = [ "PREFIX=${placeholder "out"}" ] ++ lib.optional isCross "CROSS_PREFIX=${stdenv.cc.targetPrefix}";
   enableParallelBuilding = true;
 
   nativeBuildInputs = [
