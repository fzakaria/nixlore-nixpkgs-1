From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] fluxvis: add test
Date: Tue, 04 Mar 2025 22:03:13 +0000
Message-ID: <387118.patch.30e781b1b7f3@nixpkgs.nixlore.dev>
In-Reply-To: <387118@nixpkgs.nixlore.dev>
References: <387118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387118/commits/30e781b1b7f33c944a8f97c683af07189bdc7f9c
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fluxvis/package.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/by-name/fl/fluxvis/package.nix b/pkgs/by-name/fl/fluxvis/package.nix
index 75ebbe45405e..59217f31ae82 100644
--- a/pkgs/by-name/fl/fluxvis/package.nix
+++ b/pkgs/by-name/fl/fluxvis/package.nix
@@ -2,6 +2,11 @@
   lib,
   python3,
   fetchFromGitHub,
+
+  # tests
+  fluxvis,
+  fetchurl,
+  runCommand,
 }:
 
 python3.pkgs.buildPythonApplication {
@@ -34,6 +39,16 @@ python3.pkgs.buildPythonApplication {
 
   pythonImportsCheck = [ "fluxvis" ];
 
+  # FIXME: should use the drv itself (via finalAttrs) but this doesn't seem to work with buildPyApp
+  passthru.tests.galactix = let
+    floppyImage = fetchurl {
+      url = "https://archive.org/download/galactix_202209/Galactix_d2.scp";
+      hash = "sha256-9Y8okEPMcqwBOKmue4b9Qg90BTD/rrXIDhmhs6yRc5Y=";
+    };
+  in runCommand "galactix.png" { preferLocalBuild = true; } ''
+    ${lib.getExe fluxvis} --tracks 40 write ${floppyImage} $out
+  '';
+
   meta = {
     description = "A magnetic flux visualizer for Greazeweazle-compatible floppy images";
     homepage = "https://github.com/adafruit/fluxvis/";
