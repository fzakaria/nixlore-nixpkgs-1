From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] purescm: Build using importNpmLock
Date: Thu, 08 Aug 2024 05:17:54 +0000
Message-ID: <333153.patch.7016735352c6@nixpkgs.nixlore.dev>
In-Reply-To: <333153@nixpkgs.nixlore.dev>
References: <333153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333153/commits/7016735352c639ddac596a8f53b5b534b7729c2c
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package has both a package.json & a package-lock.json file vendored, meaning we can use importNpmLock instead of implicitly using fetchNpmDeps. Instead of one gigantic fixed-output derivation importNpmLock generates one derivation per dependency.
---
 pkgs/by-name/pu/purescm/package.nix | 14 +++-----------
 1 file changed, 3 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/pu/purescm/package.nix b/pkgs/by-name/pu/purescm/package.nix
index 0eebd7f23e17..7716a8a4b583 100644
--- a/pkgs/by-name/pu/purescm/package.nix
+++ b/pkgs/by-name/pu/purescm/package.nix
@@ -1,6 +1,6 @@
 { lib
 , buildNpmPackage
-, fetchNpmDeps
+, importNpmLock
 , testers
 }:
 
@@ -25,16 +25,8 @@ let
     };
     dontNpmBuild = true;
 
-    npmDeps = fetchNpmDeps {
-      src = fileset.toSource {
-        root = ./.;
-        fileset = fileset.unions [
-          ./package-lock.json
-          ./package.json
-        ];
-      };
-      hash = "sha256-ljeFcLvIET77Q0OR6O5Ok1fGnaxaKaoywpcy2aHq/6o=";
-    };
+    npmDeps = importNpmLock { npmRoot = ./.; };
+    npmConfigHook = importNpmLock.npmConfigHook;
 
     installPhase = ''
       mkdir -p $out/share/${pname}
