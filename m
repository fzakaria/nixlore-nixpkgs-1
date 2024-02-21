From: "Evils" <evils.devils@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] kicad: doInstallCheck -> doCheck
Date: Wed, 21 Feb 2024 02:12:46 +0000
Message-ID: <290338.patch.12d12f83d6b4@nixpkgs.nixlore.dev>
In-Reply-To: <290338@nixpkgs.nixlore.dev>
References: <290338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290338/commits/12d12f83d6b44503a86e0c37e23745c2024730af
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

no longer seems necessary to use installCheckPhase
  which isn't available when building with ninja...
---
 pkgs/applications/science/electronics/kicad/base.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/science/electronics/kicad/base.nix b/pkgs/applications/science/electronics/kicad/base.nix
index 07c52ced865b..3d674fa7f9ac 100644
--- a/pkgs/applications/science/electronics/kicad/base.nix
+++ b/pkgs/applications/science/electronics/kicad/base.nix
@@ -113,7 +113,7 @@ stdenv.mkDerivation rec {
   ++ optionals (withI18n) [
     "-DKICAD_BUILD_I18N=ON"
   ]
-  ++ optionals (!doInstallCheck) [
+  ++ optionals (!doCheck) [
     "-DKICAD_BUILD_QA_TESTS=OFF"
   ]
   ++ optionals (debug) [
@@ -191,8 +191,7 @@ stdenv.mkDerivation rec {
   HOME = "$TMP";
 
   # debug builds fail all but the python test
-  doInstallCheck = !(debug);
-  installCheckTarget = "test";
+  doCheck = !(debug);
 
   pythonForTests = python.withPackages(ps: with ps; [
     numpy
@@ -200,7 +199,7 @@ stdenv.mkDerivation rec {
     cairosvg
     pytest-image-diff
   ]);
-  nativeInstallCheckInputs = optional (!stable) pythonForTests;
+  nativeCheckInputs = optional (!stable) pythonForTests;
 
   dontStrip = debug;
 
