From: "Sergei Zimmerman" <145775305+xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] cbmc: drop unused cadical from build inputs
Date: Wed, 08 Jan 2025 18:05:10 +0000
Message-ID: <372193.patch.d22cf684708b@nixpkgs.nixlore.dev>
In-Reply-To: <372193@nixpkgs.nixlore.dev>
References: <372193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372193/commits/d22cf684708bb4d835ae2384a14cd5ab5c1b065b
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is cruft left over from <https://www.github.com/NixOS/nixpkgs/pull/355122>,
which got rid of the patch to use compiled cadical instead of building from source.
---
 pkgs/by-name/cb/cbmc/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/cb/cbmc/package.nix b/pkgs/by-name/cb/cbmc/package.nix
index 59c59c031f2c..eb8697b8927b 100644
--- a/pkgs/by-name/cb/cbmc/package.nix
+++ b/pkgs/by-name/cb/cbmc/package.nix
@@ -46,10 +46,6 @@ stdenv.mkDerivation (finalAttrs: {
     makeWrapper
   ];
 
-  buildInputs = [ cadical ];
-
-  # do not download sources
-  # link existing cadical instead
   patches = [
     (substituteAll {
       src = ./0001-Do-not-download-sources-in-cmake.patch;
@@ -104,7 +100,6 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [
     "-DWITH_JBMC=OFF"
     "-Dsat_impl=cadical"
-    "-Dcadical_INCLUDE_DIR=${cadical.dev}/include"
   ];
 
   passthru.tests.version = testers.testVersion {
