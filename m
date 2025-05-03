From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] autodock-vina: 1.2.6 -> 1.2.7
Date: Sat, 03 May 2025 19:59:22 +0000
Message-ID: <403997.patch.2cba7337ec15@nixpkgs.nixlore.dev>
In-Reply-To: <403997@nixpkgs.nixlore.dev>
References: <403997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403997/commits/2cba7337ec15363dce94faf1ce24641cf84448fd
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes https://hydra.nixos.org/build/285986633
---
 .../science/chemistry/autodock-vina/default.nix             | 6 ++++--
 .../science/chemistry/autodock-vina/python-bindings.nix     | 5 ++++-
 2 files changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/science/chemistry/autodock-vina/default.nix b/pkgs/applications/science/chemistry/autodock-vina/default.nix
index 9225c94c9419..4720d536351e 100644
--- a/pkgs/applications/science/chemistry/autodock-vina/default.nix
+++ b/pkgs/applications/science/chemistry/autodock-vina/default.nix
@@ -12,13 +12,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "autodock-vina";
-  version = "1.2.6";
+  version = "1.2.7";
 
   src = fetchFromGitHub {
     owner = "ccsb-scripps";
     repo = "autodock-vina";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Y0whqBecZt5D/5HEfL005rCq4lAJTr2mUxy5rygCEtc=";
+    hash = "sha256-AQJl/EUAkdIQJZSN27sbjG7dYbQxeEb8Pd+p2kKRnvA=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/build/${
@@ -47,6 +47,8 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  passthru.boost = boost';
+
   meta = with lib; {
     description = "One of the fastest and most widely used open-source docking engines";
     homepage = "https://vina.scripps.edu/";
diff --git a/pkgs/applications/science/chemistry/autodock-vina/python-bindings.nix b/pkgs/applications/science/chemistry/autodock-vina/python-bindings.nix
index 2fa26286e53f..2b57a7d3f89b 100644
--- a/pkgs/applications/science/chemistry/autodock-vina/python-bindings.nix
+++ b/pkgs/applications/science/chemistry/autodock-vina/python-bindings.nix
@@ -2,12 +2,15 @@
   lib,
   buildPythonPackage,
   autodock-vina,
-  boost,
   swig,
   setuptools,
   numpy,
 }:
 
+let
+  inherit (autodock-vina) boost;
+in
+
 buildPythonPackage {
   inherit (autodock-vina)
     pname
