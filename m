From: "Federico Beffa" <beffa@fbengineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] chez-srfi: v1.0 -> v1.1
Date: Thu, 29 Aug 2024 09:17:18 +0000
Message-ID: <338142.patch.fc6c50e76a1a@nixpkgs.nixlore.dev>
In-Reply-To: <338142@nixpkgs.nixlore.dev>
References: <338142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338142/commits/fc6c50e76a1a0996bbe91e1592aff77725853761
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../chez-modules/chez-srfi/default.nix           | 16 +++++-----------
 1 file changed, 5 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/chez-modules/chez-srfi/default.nix b/pkgs/development/chez-modules/chez-srfi/default.nix
index d821e6d01556..317ce8f713ba 100644
--- a/pkgs/development/chez-modules/chez-srfi/default.nix
+++ b/pkgs/development/chez-modules/chez-srfi/default.nix
@@ -1,25 +1,19 @@
 { stdenv, lib, fetchFromGitHub, chez }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation rec {
   pname = "chez-srfi";
-  version = "1.0";
+  version = "1.1";
 
   src = fetchFromGitHub {
     owner = "fedeinthemix";
     repo = "chez-srfi";
-    rev = "5770486c2a85d0e3dd4ac62a97918e7c394ea507";
-    sha256 = "sha256-8icdkbYmpTpossirFoulUhJY/8Jo+2eeaMwDftbZh+g=";
+    rev = "v${version}";
+    sha256 = "sha256-yBhRNfoEt1LOn3/zd/yOWwfErN/qG/tQZnDRqEf8j/0=";
   };
 
   buildInputs = [ chez ];
 
-  buildPhase = ''
-    make PREFIX=$out CHEZ=${chez}/bin/scheme
-  '';
-
-  installPhase = ''
-    make install PREFIX=$out CHEZ=${chez}/bin/scheme
-  '';
+  makeFlags = [ "CHEZ=${lib.getExe chez}" "PREFIX=$(out)" ];
 
   doCheck = false;
 
