From: "Alexander V. Nikolaev" <avn@avnik.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gd: cleanup, modernize
Date: Fri, 10 Jan 2025 16:38:14 +0000
Message-ID: <372701.patch.3fc7fdef3923@nixpkgs.nixlore.dev>
In-Reply-To: <372701@nixpkgs.nixlore.dev>
References: <372701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372701/commits/3fc7fdef3923f01a33667a35c7fce462b5e9cb85
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Alexander V. Nikolaev <avn@avnik.info>
---
 pkgs/development/libraries/gd/default.nix | 4 ----
 pkgs/top-level/all-packages.nix           | 4 +---
 2 files changed, 1 insertion(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/gd/default.nix b/pkgs/development/libraries/gd/default.nix
index d7b50cce5d52..cadb226b1190 100644
--- a/pkgs/development/libraries/gd/default.nix
+++ b/pkgs/development/libraries/gd/default.nix
@@ -72,10 +72,6 @@ stdenv.mkDerivation rec {
     "out"
   ];
 
-  postFixup = ''
-    moveToOutput "bin/gdlib-config" $dev
-  '';
-
   enableParallelBuilding = true;
 
   doCheck = false; # fails 2 tests
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 147d5b23b31b..184e4494c9ee 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8981,9 +8981,7 @@ with pkgs;
 
   gettext = callPackage ../development/libraries/gettext { };
 
-  gd = callPackage ../development/libraries/gd {
-    automake = automake115x;
-  };
+  gd = callPackage ../development/libraries/gd { };
 
   gdal = callPackage ../development/libraries/gdal { };
 
