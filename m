From: "rein" <manavrj.07@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/17] Updated default.nix
Date: Thu, 26 Dec 2024 17:08:32 +0000
Message-ID: <368381.patch.f682ac66b002@nixpkgs.nixlore.dev>
In-Reply-To: <368381@nixpkgs.nixlore.dev>
References: <368381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368381/commits/f682ac66b002797f67ca38c1d6a2cf71e3ab0128
X-GitHub-Login: qxrein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/miniforge/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/miniforge/default.nix b/pkgs/development/python-modules/miniforge/default.nix
index f975b3ebbe04..77076763641f 100644
--- a/pkgs/development/python-modules/miniforge/default.nix
+++ b/pkgs/development/python-modules/miniforge/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, python3, conda }:
+{ lib, buildPythonPackage, stdenv, fetchFromGitHub, python3, conda }:
 
 stdenv.mkDerivation rec {
   pname = "miniforge";
@@ -19,12 +19,12 @@ stdenv.mkDerivation rec {
     ln -s $out/miniforge3/bin/conda $out/bin/miniforge-conda
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Conda-forge distribution with mamba";
     homepage = "https://github.com/conda-forge/miniforge";
     license = licenses.bsd3;
     platforms = platforms.unix;
     maintainers = with maintainers;
-      [ ]; 
+      [ qxrein ]; 
   };
 }
