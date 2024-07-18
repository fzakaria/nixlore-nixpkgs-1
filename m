From: "someplaceguy" <someplaceguy@wizy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] polyml: fix LINK path in `polyc` script
Date: Thu, 18 Jul 2024 22:49:41 +0000
Message-ID: <328280.patch.27480289f373@nixpkgs.nixlore.dev>
In-Reply-To: <328280@nixpkgs.nixlore.dev>
References: <328280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328280/commits/27480289f37306edaaced927dd3b9e823f303561
X-GitHub-Login: someplaceguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/polyml/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/compilers/polyml/default.nix b/pkgs/development/compilers/polyml/default.nix
index c82a88bb2793..9cc554490423 100644
--- a/pkgs/development/compilers/polyml/default.nix
+++ b/pkgs/development/compilers/polyml/default.nix
@@ -1,11 +1,18 @@
 { lib
 , stdenv
+, pkgsHostTarget
 , fetchFromGitHub
 , autoreconfHook
 , gmp
 , libffi
 }:
 
+let
+
+  hostCC = pkgsHostTarget.gcc;
+
+in
+
 stdenv.mkDerivation rec {
   pname = "polyml";
   version = "5.9.1";
@@ -39,6 +46,11 @@ stdenv.mkDerivation rec {
     runHook postCheck
   '';
 
+  preInstall = ''
+    substituteInPlace polyc \
+      --replace-fail "LINK=\"$CXX\"" "LINK=\"${lib.getExe' hostCC "c++"}\""
+  '';
+
   meta = with lib; {
     description = "Standard ML compiler and interpreter";
     longDescription = ''
