From: "Elian Doran" <contact@eliandoran.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tkimg: fix build on darwin
Date: Sat, 18 May 2024 16:01:09 +0000
Message-ID: <312696.patch.97f6f6a2f405@nixpkgs.nixlore.dev>
In-Reply-To: <312696@nixpkgs.nixlore.dev>
References: <312696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312696/commits/97f6f6a2f405fbd70302d4bb6f574402ff3f80dd
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/tkimg/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/tkimg/default.nix b/pkgs/development/libraries/tkimg/default.nix
index 094a6b5dda3d..90970a45602a 100644
--- a/pkgs/development/libraries/tkimg/default.nix
+++ b/pkgs/development/libraries/tkimg/default.nix
@@ -1,4 +1,4 @@
-{ lib, fetchsvn, tcl, tcllib, tk, xorg }:
+{ stdenv, lib, fetchsvn, tcl, tcllib, tk, xorg, darwin }:
 
 tcl.mkTclDerivation rec {
   pname = "tkimg";
@@ -16,7 +16,9 @@ tcl.mkTclDerivation rec {
     "--with-tkinclude=${tk.dev}/include"
   ];
 
-  buildInputs = [ xorg.libX11 tcllib ];
+  buildInputs = [ xorg.libX11 tcllib ] ++ lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [
+    Cocoa
+  ]);
 
   meta = {
     homepage = "https://sourceforge.net/projects/tkimg/";
