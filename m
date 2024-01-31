From: "Eldritch Cookie" <eldritch.cookie@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/23] fribidi: add pkgConfigModules metadata and corresponding test
Date: Wed, 31 Jan 2024 00:07:15 +0000
Message-ID: <285125.patch.80558129d634@nixpkgs.nixlore.dev>
In-Reply-To: <285125@nixpkgs.nixlore.dev>
References: <285125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285125/commits/80558129d634410b24c53f47acc9b11f75bcdafb
X-GitHub-Login: eldritch-cookie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/fribidi/default.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/fribidi/default.nix b/pkgs/development/libraries/fribidi/default.nix
index 613725a2672e..47df805c9ce0 100644
--- a/pkgs/development/libraries/fribidi/default.nix
+++ b/pkgs/development/libraries/fribidi/default.nix
@@ -6,9 +6,10 @@
 , pkg-config
 , fixDarwinDylibNames
 , python3
+, testers
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: rec {
   pname = "fribidi";
   version = "1.0.13";
 
@@ -32,10 +33,18 @@ stdenv.mkDerivation rec {
   doCheck = true;
   nativeCheckInputs = [ python3 ];
 
+  passthru = {
+    tests = {
+      pkg-config = testers.hasPkgConfigModules {
+        package = finalAttrs.finalPackage;
+      };
+    };
+  };
   meta = with lib; {
     homepage = "https://github.com/fribidi/fribidi";
     description = "GNU implementation of the Unicode Bidirectional Algorithm (bidi)";
     license = licenses.lgpl21;
     platforms = platforms.unix;
+    pkgConfigModules = ["fribidi"];
   };
-}
+})
