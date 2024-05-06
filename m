From: "Steve Purcell" <steve@sanityinc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libdevil: check for clang rather than darwin when setting cxxflags
Date: Mon, 06 May 2024 17:28:09 +0000
Message-ID: <309606.patch.90df6a379205@nixpkgs.nixlore.dev>
In-Reply-To: <309606@nixpkgs.nixlore.dev>
References: <309606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309606/commits/90df6a379205eeb94b176a46b549745579d7489b
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: éclairevoyant <848000+eclairevoyant@users.noreply.github.com>
---
 pkgs/development/libraries/libdevil/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libdevil/default.nix b/pkgs/development/libraries/libdevil/default.nix
index c5c1686ac74e..26c30227f549 100644
--- a/pkgs/development/libraries/libdevil/default.nix
+++ b/pkgs/development/libraries/libdevil/default.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   configureFlags = [ "--enable-ILU" "--enable-ILUT" ];
 
-  CXXFLAGS = lib.optionalString stdenv.isDarwin "-Wno-register";
+  CXXFLAGS = lib.optionalString stdenv.cc.isClang "-Wno-register";
 
   preConfigure = ''
     sed -i 's, -std=gnu99,,g' configure
