From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] naja: 0-unstable-2025-01-13 -> 0.1.16
Date: Mon, 16 Jun 2025 12:12:53 +0000
Message-ID: <417226.patch.2974885704e6@nixpkgs.nixlore.dev>
In-Reply-To: <417226@nixpkgs.nixlore.dev>
References: <417226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417226/commits/2974885704e67baf333c64d39b06e4f06d5c27a5
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also:
- use finalAttrs
- add update script
---
 pkgs/by-name/na/naja/package.nix | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/na/naja/package.nix b/pkgs/by-name/na/naja/package.nix
index 4c2ff3b7218e..10695db23b28 100644
--- a/pkgs/by-name/na/naja/package.nix
+++ b/pkgs/by-name/na/naja/package.nix
@@ -12,16 +12,17 @@
   python3,
   tbb_2021_11,
   buildPackages,
+  nix-update-script,
 }:
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "naja";
-  version = "0-unstable-2025-01-13";
+  version = "0.1.16";
 
   src = fetchFromGitHub {
     owner = "najaeda";
     repo = "naja";
-    rev = "ffc29daa22e02565b2a0a108f8e65236cdee413a";
-    hash = "sha256-XGlgSUHSpHxNrms50pOQ9eoGZ6y79Rbm/sDYW2C4qsg=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-MwMpxmmr8fJN49RkRguiEEwPVUIm+OcNFjEixpjn9UY=";
     fetchSubmodules = true;
   };
 
@@ -74,12 +75,14 @@ stdenv.mkDerivation {
     (lib.cmakeFeature "CAPNPC_CXX_EXECUTABLE" (lib.getExe' buildPackages.capnproto "capnpc-c++"))
   ];
 
-  doCheck = true;
-
   postInstall = ''
     moveToOutput lib/libnaja_bne.so $lib
   '';
 
+  doCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Structural Netlist API (and more) for EDA post synthesis flow development";
     homepage = "https://github.com/najaeda/naja";
@@ -88,4 +91,4 @@ stdenv.mkDerivation {
     mainProgram = "naja_edit";
     platforms = lib.platforms.all;
   };
-}
+})
