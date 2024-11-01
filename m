From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] bencodetools: Drop python module building
Date: Fri, 01 Nov 2024 13:10:03 +0000
Message-ID: <352867.patch.33ec1b434b4e@nixpkgs.nixlore.dev>
In-Reply-To: <352867@nixpkgs.nixlore.dev>
References: <352867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352867/commits/33ec1b434b4e7cc6aceb0893fbf2ed0c8aed43ff
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Newest python makes "setup.py install" not work anymore. This is likely better handled by making this
a proper pythonPackages entry anyway.
---
 pkgs/by-name/be/bencodetools/package.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/be/bencodetools/package.nix b/pkgs/by-name/be/bencodetools/package.nix
index b6a9ab68dda0..3ea2307397b7 100644
--- a/pkgs/by-name/be/bencodetools/package.nix
+++ b/pkgs/by-name/be/bencodetools/package.nix
@@ -2,7 +2,6 @@
   stdenv,
   lib,
   fetchFromGitLab,
-  python3,
 }:
 
 stdenv.mkDerivation {
@@ -24,13 +23,20 @@ stdenv.mkDerivation {
 
   enableParallelBuilding = true;
 
-  nativeBuildInputs = [
-    (python3.withPackages (ps: with ps; [ distutils ]))
+  configureFlags = [
+    (lib.strings.withFeature false "python")
   ];
 
   # installCheck instead of check due to -install_name'd library on Darwin
   doInstallCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
-  installCheckTarget = "check";
+
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    ./bencodetest
+
+    runHook postInstallCheck
+  '';
 
   meta = with lib; {
     description = "Collection of tools for manipulating bencoded data";
